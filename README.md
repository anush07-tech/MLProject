# End-to-End Student Exam Performance Indicator

A machine learning web application that predicts a student's **math score** from demographic and academic inputs. The model is served through a Flask web app, packaged with Docker, and deployed on AWS Elastic Beanstalk.

## Live Demo

[Try the Student Exam Performance Predictor](http://studentsperformance-env.eba-ujaw58np.ap-southeast-2.elasticbeanstalk.com/predictdata)

## Project Overview

Schools want to know which factors relate to student performance. This project predicts a student's math score from:

- Gender
- Race/ethnicity group
- Parental level of education
- Lunch type (standard or free/reduced)
- Test preparation course (completed or none)
- Reading score
- Writing score

The web form takes these inputs and returns the predicted math score.

## Dataset

`notebook/data/StudentsPerformance.csv` contains 1,000 students with 8 columns. The target is `math score`.

## Pipeline

1. **Data ingestion** (`src/components/data_ingestion.py`): reads the CSV and splits it 80/20 into train and test sets, with `random_state=42`.
2. **Data transformation** (`src/components/data_transformation.py`): one-hot encodes the categorical columns and scales the numeric columns, then saves `artifacts/preprocessor.pkl`.
3. **Model training** (`src/components/model_trainer.py`): trains eight regression models and compares them on the test set. The best model is saved to `artifacts/model.pkl`.
4. **Prediction** (`src/pipeline/predict_pipeline.py`): loads the saved preprocessor and model, then predicts the math score for a new student.

## Model Results

The deployed model is **Linear Regression**. Its test set results are:

| Metric | Value |
|---|---|
| R² score | 0.879 |
| Mean absolute error | 4.22 points |
| Root mean squared error | 5.43 points |

The notebook also compares Lasso, Ridge, K-Neighbors, Decision Tree, Random Forest, XGBoost, CatBoost, and AdaBoost. See `notebook/data/2.MODEL TRAINING.ipynb`.

## Repository Structure

```
├── application.py                  # Flask app (home page and /predictdata)
├── src/
│   ├── components/                 # Ingestion, transformation, model trainer
│   ├── pipeline/                   # Training and prediction pipelines
│   ├── exception.py                # Custom exception handling
│   ├── logger.py                   # Logging setup
│   └── utils.py                    # Save and load helpers
├── templates/                      # home.html and index.html
├── artifacts/                      # Saved model, preprocessor, and data splits
├── notebook/data/                  # Dataset and EDA and training notebooks
├── Dockerfile
├── Procfile
├── requirements.txt                # Runtime dependencies
├── requirements-dev.txt            # Training and EDA dependencies
└── setup.py
```

## Installation

Requires Python 3.10 or later.

```bash
git clone https://github.com/anush07-tech/MLProject.git
cd MLProject
pip install -r requirements.txt
```

To retrain or explore the notebooks, also install the development requirements:

```bash
pip install -r requirements-dev.txt
```

## Usage

### Run the web app locally

```bash
python application.py
```

Open `http://localhost:8080/predictdata`, fill in the form, and submit.

### Run with Docker

```bash
docker build -t student-performance .
docker run -p 8080:8080 student-performance
```

### Retrain the model

Run `src/pipeline/train_pipeline.py`, or open `notebook/data/2.MODEL TRAINING.ipynb`. This rewrites the files in `artifacts/`.

## Deployment

The app is deployed on AWS Elastic Beanstalk (Python 3.11 on Amazon Linux 2023). GitHub is connected to AWS CodePipeline, which deploys each push to the main branch.

## Technologies

Python, pandas, NumPy, scikit-learn, Flask, Gunicorn, dill, Docker, AWS Elastic Beanstalk, AWS CodePipeline

## Author

Anush A
