import joblib
import pickle
import os
import sklearn
import traceback

print(f"Python executable: {os.sys.executable}")
print(f"scikit-learn version: {sklearn.__version__}")

model_path = 'model.pkl'
scaler_path = 'scaler.pkl'

if os.path.exists(model_path):
    print(f"Found {model_path}, attempting to load with joblib...")
    try:
        m = joblib.load(model_path)
        print(f"Loaded with joblib: type={type(m)}")
    except Exception as e:
        print("joblib.load failed:")
        traceback.print_exc()
        print("Trying pickle.load...")
        try:
            with open(model_path,'rb') as f:
                m = pickle.load(f)
            print(f"Loaded with pickle: type={type(m)}")
        except Exception:
            print("pickle.load also failed:")
            traceback.print_exc()
else:
    print(f"{model_path} not found")

if os.path.exists(scaler_path):
    print(f"Found {scaler_path}, attempting to load with joblib...")
    try:
        s = joblib.load(scaler_path)
        print(f"Loaded with joblib: type={type(s)}")
    except Exception:
        print("joblib.load failed for scaler:")
        traceback.print_exc()
        print("Trying pickle.load...")
        try:
            with open(scaler_path,'rb') as f:
                s = pickle.load(f)
            print(f"Loaded with pickle: type={type(s)}")
        except Exception:
            print("pickle.load also failed for scaler:")
            traceback.print_exc()
else:
    print(f"{scaler_path} not found")
