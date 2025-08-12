BACKED_OPENAPI_URL ?= http://localhost:8000/openapi.json
gen-backend-schemas: check-venv
	datamodel-codegen \
		--use-standard-collections \
		--use-subclass-enum \
		--use-union-operator \
		--field-constraints \
		--target-python-version=3.11 \
		--output-model-type=pydantic_v2.BaseModel \
		--input-file-type=openapi \
		--capitalise-enum-members \
		--strict-nullable \
		--use-schema-description \
		--snake-case-field \
		--wrap-string-literal \
		--use-double-quotes \
		--set-default-enum-member \
		--use-annotated \
		--url ${BACKED_OPENAPI_URL} \
		> auto_gen.py
