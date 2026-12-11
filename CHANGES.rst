### 4.6 <small> Unreleased </small>
 - Improve automated scanning of dependencies for known vulnerabilities

### 4.5 <small> 2026-08-05 </small>
 - Downgrad all logging levels from info to debug

### 4.4 <small> 2026-08-06 </small>
 - Function create_index()'s error for a non-autocommit connection now includes a short code example showing the fix
 - Function create_index() now checks upfront that its connection is in autocommit mode, instead of only failing partway through creating indexes

### 4.3 <small> 2026-08-06 </small>
 - Function create_index() now also accepts a database engine directly and accepts 'MB'/'KB' string for max_maintenance_work_mem

### 4.2 <small> 2026-08-05 </small>
 - Fix create_index() occasionally hanging and then failing with a closed-connection error when called on
   a connection that still had an open transaction; it now raises a clear error immediately instead, and a
   new autocommit_connection() helper is available for calling it safely

### 4.1 <small> 2026-08-04 </small>
 - Fix security vulnerabilities in the code-formatting developer tooling (black, pip, setuptools, wheel,
   zipp) by upgrading pinned tool versions; this only affects the internal formatting/linting workflow, not
   the published library

### 4.0 <small> 2026-08-04 </small>
 - **Breaking:** Require sqlalchemy 2.0 or higher
 - **Breaking:** db.py helper functions (get_indexes, create_index, get_constraints, get_dependent_views,
   get_dependent_matviews, get_privileges, get_clustered_tables) now only accept a sqlalchemy Connection as
   their 'executor' argument (e.g. from `DatabaseManager.get_connection()`); a bare Engine or raw DBAPI
   cursor (Django, psycopg2) is no longer supported
 - Rename get_dependent_views()'s 'engine' parameter to 'executor', matching the rest of db.py
 - Fix get_privileges() passing unused arguments to a query that didn't need them
 - DatabaseManager.execute() now always converts plain SQL strings to text() internally
 - Raise supported Python range from 3.7-3.12 to 3.7-3.14, now that sqlalchemy 2.0 no longer caps it

### 3.2 <small> 2026-06-03 </small>
 - Fix broken link to Nexus documentation

### 3.1 <small> 2026-05-22 </small>
 - Update readme
 - Fix python_requires upper bound from <=3.12.9 to <3.13 to support all Python 3.12 patch releases

### 3.0 <small> 2025-10-11 </small>
 - Ensure that 'get_constraints' always outputs the same keys for child and principal constraints
 - Output key 'col' of 'get_constraints' is now an array to facilitate multi-column constraints
 
### 2.6 <small> 2025-05-06 </small>
 - Fix table constraints by preventing duplicate self-referencing foreign keys

### 2.5 <small> 2025-04-8 </small>
 - Extend pyproject.toml to tell pip to use setuptools to build this package

### 2.4 <small> 2025-02-11 </small>
 - Enable to work with python 3.12.9

### 2.3 <small> 2025-02-11 </small>
 - Change project name from 'stellaspark-utils' to 'stellaspark_utils' to comply with pypi's 'PEP 625'
 - Enable to work with python 3.12

### 2.2 <small> 2025-02-07 </small>
 - Ensure sqlalchemy version < 2.0 to avoid that engine.execute requires a text(string) instead of just a string
 - Add 'psycopg2-binary' to setup.py install-requires
 - Setup pytests
 - Enable make_nice to autoformat code
 - Use docker devcontainers for local development

### 2.1 <small> 2024-10-11 </small>
 - Add db.get_tables()

### 2.0 <small> 2024-10-11 </small>
 - Make db.DatabaseManager._max_memory_mb an integer instead of string and make it public

### 1.9 <small> 2024-10-11 </small>
 - Use consistent argument 'executor' in db.py instead of mixed 'executor' and 'engine'
 - Improve docstrings in db.py

### 1.8 <small> 2024-10-11 </small>
 - Relocate db.make_identifier() to text.make_identifier()
 - Fix all typehints in text.py
 - Add ExecutorType which is sqlalchemy Engine or Connection
 - Make _get_connection() a public method get_connection() so the connection can be used in other db/text functions

### 1.7 <small> 2024-10-11 </small>
 - Fix all typehints in db.py

### 1.6 <small> 2024-10-11 </small>
 - Let db.DatabaseManager.execute() return its result

### 1.5 <small> 2024-10-11 </small>
 - Add method db.DatabaseManager.execute() and make db.DatabaseManager._get_connection() private method

### 1.4 <small> 2024-10-08 </small>
 - Fix 'MB' issue in db.DatabaseManager.get_connection()

### 1.3 <small> 2024-10-08 </small>
 - Improve validation of DatabaseManager argument 'db_settings'

### 1.2 <small> 2024-10-08 </small>
 - Move generics.make_identifier() to module db.make_identifier()
 - Enable argument 'db_settings' on db.DatabaseManager()

### 1.1 <small> 2024-10-07 </small>
 - Add text.extract_sql_columns()

### 1.0 <small> 2024-10-07 </small>
 - Add db.DatabaseManager()

### 0.9 <small> 2024-10-07 </small>
 - Add functions db.create_index(), generics.make_identifier()

### 0.8 <small> 2024-10-04 </small>
 - Fall back to manual release (subprocess makes corrupt dist)

### 0.7 <small> 2024-10-04 </small>
 - Relocate version.txt to inside the package

### 0.6 <small> 2024-10-04 </small>
 - Let setup.py use its own read_version_from_txt()

### 0.5 <small> 2024-10-04 </small>
 - Let setup.py read version from version.txt, no environmental variables anymore

### 0.4 <small> 2024-10-04 </small>
 - Test whether we can go to development status 'Production/Stable'

### 0.3 <small> 2024-10-04 </small>
 - Remove constants.py. Make setup.py independent

### 0.2 <small> 2024-10-04 </small>
 - Improve release process

### 0.1 <small> 2024-10-03 </small>
 - Initial release (beta version)
 - Automate release process
