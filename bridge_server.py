#!/usr/bin/env python3

import ast
import json
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from pathlib import Path

import pandas as pd
from catboost import CatBoostClassifier


ROOT = Path(__file__).resolve().parent
SOURCE_PATH = ROOT / "chronognosis" / "chronognosis.py"
WEIGHTS_DIR = ROOT / "weights"
DX_LABELS = ["LBD", "LBD-AD", "PSP", "PSP-AD", "PSP-LBD", "MSA", "CBD", "AD", "FTLD"]
BRIDGE_VERSION = "bridge-v2"
MODELS = {}


def load_rename_dict():
    tree = ast.parse(SOURCE_PATH.read_text(encoding="utf-8"))
    for node in ast.walk(tree):
        if isinstance(node, ast.Assign):
            for target in node.targets:
                if isinstance(target, ast.Name) and target.id == "rename_dict":
                    return ast.literal_eval(node.value)
    raise RuntimeError("rename_dict could not be found in chronognosis.py")


RENAME_DICT = load_rename_dict()
RAW_FEATURE_NAMES = list(RENAME_DICT.keys())
HUMAN_TO_RAW = {human_name: raw_name for raw_name, human_name in RENAME_DICT.items()}


def get_model(year_threshold):
    if year_threshold not in MODELS:
        weight_path = WEIGHTS_DIR / f"catboost_model_{year_threshold}_yr.cbm"
        model = CatBoostClassifier(iterations=1000, learning_rate=0.1, depth=6, verbose=False)
        model.load_model(str(weight_path))
        MODELS[year_threshold] = model
    return MODELS[year_threshold]


def build_case_frame(rows):
    values = {raw_name: 50.0 for raw_name in RAW_FEATURE_NAMES}

    for row in rows:
        index = row.get("index")
        onset = row.get("onset")

        raw_name = HUMAN_TO_RAW.get(index)
        if raw_name is None or onset in (None, ""):
            continue

        try:
            values[raw_name] = float(onset)
        except (TypeError, ValueError):
            continue

    return pd.DataFrame(
        [[values[raw_name] for raw_name in RAW_FEATURE_NAMES]],
        columns=RAW_FEATURE_NAMES,
    ).fillna(50)


def predict(rows, year_threshold):
    frame = build_case_frame(rows)
    model = get_model(year_threshold)
    probabilities = model.predict_proba(frame)[0]

    indexed = list(zip(DX_LABELS, probabilities))
    indexed.sort(key=lambda item: item[1], reverse=True)
    top_label, top_probability = indexed[0]
    probability_map = {label: float(probability) for label, probability in indexed}

    return {
        "predictedLabel": top_label,
        "confidence": float(top_probability),
        "modelVersion": f"chronognosis-{year_threshold}yr-local-{BRIDGE_VERSION}",
        "rawOutput": json.dumps(probability_map, ensure_ascii=False),
    }


class ChronognosisHandler(BaseHTTPRequestHandler):
    def do_POST(self):
        if self.path != "/predict":
            self.send_error(404, "Not Found")
            return

        try:
            content_length = int(self.headers.get("Content-Length", "0"))
            body = self.rfile.read(content_length)
            payload = json.loads(body.decode("utf-8"))

            rows = payload.get("rows", [])
            year_threshold = int(payload.get("yearThreshold", 3))
            result = predict(rows, year_threshold)
            self.send_json(200, result)
        except Exception as error:  # pragma: no cover - bridge diagnostics
            self.send_json(500, {"error": str(error)})

    def log_message(self, format, *args):
        print(format % args)

    def send_json(self, status_code, payload):
        encoded = json.dumps(payload, ensure_ascii=False).encode("utf-8")
        self.send_response(status_code)
        self.send_header("Content-Type", "application/json; charset=utf-8")
        self.send_header("Content-Length", str(len(encoded)))
        self.end_headers()
        self.wfile.write(encoded)


def main():
    server = ThreadingHTTPServer(("127.0.0.1", 8000), ChronognosisHandler)
    print("Chronognosis bridge listening on http://127.0.0.1:8000")
    server.serve_forever()


if __name__ == "__main__":
    main()
