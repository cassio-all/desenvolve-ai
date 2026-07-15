from factory.intake.complements import load_complements, save_complement
from factory.intake.evaluator import evaluate_submission, recommend_complement
from factory.intake.scorecards import (
    BUSINESS_CASE_CRITERIA,
    COLLECTION_BC,
    COLLECTION_UX,
    CUTOFF,
    NAVIGABILITY_CRITERIA,
)

__all__ = [
    "evaluate_submission",
    "recommend_complement",
    "build_business_case_advice",
    "load_complements",
    "save_complement",
    "BUSINESS_CASE_CRITERIA",
    "NAVIGABILITY_CRITERIA",
    "COLLECTION_BC",
    "COLLECTION_UX",
    "CUTOFF",
]


def __getattr__(name: str):
    if name == "build_business_case_advice":
        from factory.intake.business_case_advisor import build_business_case_advice
        return build_business_case_advice
    raise AttributeError(name)
