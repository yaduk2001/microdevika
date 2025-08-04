import pandas as pd
import numpy as np
from sklearn.ensemble import RandomForestClassifier
import joblib
import sys
import json

def predict_gift(age, cost, occasion):
    try:
        # Load the model
        model = joblib.load('assets/ml_model/gift_predictor_model.joblib')
        
        # Prepare input data
        input_data = pd.DataFrame({
            'age': [age],
            'cost': [cost],
            f'occasion_{occasion}': [1]
        })
        
        # Add missing occasion columns with 0s
        for occ in ['Birthday', 'Wedding', 'Anniversary', 'Graduation', 'Christmas']:
            if f'occasion_{occ}' not in input_data.columns and occ != occasion:
                input_data[f'occasion_{occ}'] = 0
        
        # Make prediction
        prediction = model.predict(input_data)[0]
        proba = model.predict_proba(input_data)[0]
        confidence = float(max(proba) * 100)
        
        return {
            'success': True,
            'prediction': prediction,
            'confidence': confidence,
            'message': f"Suggested gift: {prediction} (Confidence: {confidence:.2f}%)"
        }
        
    except Exception as e:
        return {
            'success': False,
            'error': str(e)
        }

if __name__ == "__main__":
    # Get arguments from command line
    age = int(sys.argv[1])
    cost = float(sys.argv[2])
    occasion = sys.argv[3]
    
    # Make prediction and print result as JSON
    result = predict_gift(age, cost, occasion)
    print(json.dumps(result)) 