import pandas as pd
import numpy as np
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier
import joblib

class GiftPredictorAPI:
    def __init__(self):
        self.model = None
        self.feature_columns = None
        self.model_path = 'gift_predictor_model.joblib'
        self.features_path = 'feature_columns.joblib'
        
    def initialize(self):
        """Initialize the model - either load existing or train new"""
        try:
            print("Attempting to load existing model...")
            self.model = joblib.load(self.model_path)
            self.feature_columns = joblib.load(self.features_path)
            print("Model loaded successfully!")
        except:
            print("No existing model found. Training new model...")
            self.train_model()

    def predict(self, data):
        """Make a prediction for given input data"""
        try:
            # Validate input
            required_fields = ['age', 'cost', 'occasion']
            for field in required_fields:
                if field not in data:
                    return {
                        'success': False,
                        'error': f'Missing required field: {field}'
                    }
            
            # Create input DataFrame
            input_data = pd.DataFrame(columns=self.feature_columns)
            input_data.loc[0] = 0
            
            # Set age and cost
            input_data.loc[0, 'age'] = data['age']
            input_data.loc[0, 'cost'] = data['cost']
            
            # Set occasion
            occasion_column = f"occasion_{data['occasion']}"
            if occasion_column in self.feature_columns:
                input_data.loc[0, occasion_column] = 1
            
            # Make prediction
            prediction = self.model.predict(input_data)[0]
            
            # Get prediction probability
            proba = self.model.predict_proba(input_data)[0]
            confidence = round(max(proba) * 100, 2)
            
            return {
                'success': True,
                'prediction': prediction,
                'confidence': confidence,
                'message': f"Suggested gift: {prediction} (Confidence: {confidence}%)"
            }
            
        except Exception as e:
            return {
                'success': False,
                'error': str(e)
            }

    def train_model(self):
        """Train the model and save it"""
        print("Training model...")
        
        # Create and prepare dataset
        df = self._create_sample_data()
        
        # Prepare features
        X = df[['age', 'cost']]
        occasion_dummies = pd.get_dummies(df['occasion'], prefix='occasion')
        X = pd.concat([X, occasion_dummies], axis=1)
        y = df['gift']
        
        # Store feature columns
        self.feature_columns = X.columns.tolist()
        
        # Split and train
        X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)
        
        # Train model
        self.model = RandomForestClassifier(n_estimators=100, random_state=42)
        self.model.fit(X_train, y_train)
        
        accuracy = self.model.score(X_test, y_test)
        print(f"Model trained successfully! Accuracy: {accuracy:.2f}")
        
        # Save the model and features
        print("Saving model...")
        joblib.dump(self.model, self.model_path)
        joblib.dump(self.feature_columns, self.features_path)
        print("Model saved successfully!")

    def _create_sample_data(self):
        np.random.seed(42)
        data = {
            'age': np.random.randint(1, 80, 1000),
            'cost': np.random.uniform(10, 1000, 1000),
            'occasion': np.random.choice(['Birthday', 'Wedding', 'Anniversary', 'Graduation', 'Christmas'], 1000),
            'gift': []
        }
        
        # Define gift categories based on occasion and price range
        gifts = {
            'Birthday': {
                'low': ['Books', 'Gift Card', 'Accessories'],
                'medium': ['Headphones', 'Smart Watch', 'Gaming Accessories'],
                'high': ['Gaming Console', 'iPhone', 'Laptop']
            },
            'Wedding': {
                'low': ['Photo Frame', 'Decorative Items', 'Cookware Set'],
                'medium': ['Home Appliance', 'Smart Home Device', 'Dining Set'],
                'high': ['Luxury Watch', 'Travel Package', 'Furniture Set']
            },
            'Anniversary': {
                'low': ['Custom Photo Album', 'Scented Candles', 'Personalized Items'],
                'medium': ['Jewelry', 'Weekend Getaway', 'Smart Home Device'],
                'high': ['Diamond Jewelry', 'Luxury Vacation', 'Designer Watch']
            },
            'Graduation': {
                'low': ['Professional Bag', 'Books', 'Gift Card'],
                'medium': ['Tablet', 'Professional Watch', 'Camera'],
                'high': ['Laptop', 'Investment Certificate', 'Car Accessories']
            },
            'Christmas': {
                'low': ['Winter Accessories', 'Books', 'Decorative Items'],
                'medium': ['Smart Speaker', 'Gaming Console', 'Fitness Tracker'],
                'high': ['iPhone', 'Gaming PC', 'Home Theater System']
            }
        }
        
        # Assign gifts based on age, cost, and occasion
        for i in range(1000):
            age = data['age'][i]
            cost = data['cost'][i]
            occasion = data['occasion'][i]
            
            # Determine price range
            if cost < 100:
                price_range = 'low'
            elif cost < 500:
                price_range = 'medium'
            else:
                price_range = 'high'
            
            # Select gift based on occasion and price range
            possible_gifts = gifts[occasion][price_range]
            gift = np.random.choice(possible_gifts)
            data['gift'].append(gift)
        
        return pd.DataFrame(data)

# Example usage:
if __name__ == '__main__':
    # Initialize the API
    predictor = GiftPredictorAPI()
    predictor.initialize()
    
    # Example prediction
    test_input = {
        'age': 25,
        'cost': 300,
        'occasion': 'Birthday'
    }
    
    result = predictor.predict(test_input)
    print(result) 