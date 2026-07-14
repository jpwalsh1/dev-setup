#!/usr/bin/env zsh

# ~/pydata.sh
#
# Updated 2026:
# - Python 2 is EOL (Jan 2020); the py2-data environment is kept below only
#   as a historical record and is fully commented out.
# - easy_install is dead; pip ships with Homebrew Python.
# - Homebrew on Apple Silicon lives at /opt/homebrew, so python3 is at
#   /opt/homebrew/bin/python3 (not /usr/local/bin).
# - virtualenvwrapper still works under zsh; sourced from ~/.extra.
#   Consider `uv` (brew install uv) as the modern alternative.

# Removed user's cached credentials
# This script might be run with .dots, which uses elevated privileges
sudo -K

BREW_PREFIX="$(brew --prefix)"   # /opt/homebrew on Apple Silicon
PYTHON3="${BREW_PREFIX}/bin/python3"

echo "------------------------------"
echo "Setting up pip."

# DEPRECATED: easy_install was removed with Python 2 / setuptools 52
#easy_install pip
# pip comes with Homebrew Python; just make sure python is installed
brew list python &> /dev/null || brew install python

###############################################################################
# Virtual Environments                                                        #
###############################################################################

echo "------------------------------"
echo "Setting up virtual environments."

# Install virtual environments globally
# It fails to install virtualenv if PIP_REQUIRE_VIRTUALENV was true
export PIP_REQUIRE_VIRTUALENV=false
# --break-system-packages is required with modern Homebrew Python (PEP 668);
# alternatively use pipx or uv for tool installs.
"$PYTHON3" -m pip install --break-system-packages pbr virtualenv stevedore virtualenvwrapper

echo "------------------------------"
echo "Source virtualenvwrapper from ~/.extra"

EXTRA_PATH=~/.extra
echo $EXTRA_PATH
echo "" >> $EXTRA_PATH
echo "" >> $EXTRA_PATH
echo "# Source virtualenvwrapper, added by pydata.sh" >> $EXTRA_PATH
echo "export WORKON_HOME=~/.virtualenvs" >> $EXTRA_PATH
echo "export VIRTUALENVWRAPPER_PYTHON=${PYTHON3}" >> $EXTRA_PATH
echo "source ${BREW_PREFIX}/bin/virtualenvwrapper.sh" >> $EXTRA_PATH
source $EXTRA_PATH

###############################################################################
# Python 2 Virtual Environment                                                #
# DEPRECATED: Python 2 reached end-of-life in January 2020 and cannot be     #
# installed via Homebrew anymore. Kept for historical reference only.        #
###############################################################################

#echo "------------------------------"
#echo "Setting up py2-data virtual environment."
#
#mkvirtualenv --python=/usr/local/bin/python2 py2-data
#workon py2-data
#
#pip install numpy scipy matplotlib pandas sympy nose unittest2 seaborn \
#    scikit-learn tensorflow "ipython[all]" bokeh Flask sqlalchemy \
#    mysql-python psycopg2

###############################################################################
# Python 3 Virtual Environment                                                #
###############################################################################

echo "------------------------------"
echo "Setting up py3-data virtual environment."

# Create a Python3 data environment
mkvirtualenv --python="$PYTHON3" py3-data
workon py3-data

# Install Python data modules
pip install numpy
pip install scipy
pip install matplotlib
pip install pandas
pip install sympy
pip install seaborn
pip install pytest        # DEPRECATED: nose/unittest2 are dead; pytest replaces them
pip install scikit-learn
pip install tensorflow    # native Apple Silicon wheels exist now
#pip install tensorflow-metal  # optional: GPU acceleration on Apple Silicon
pip install jupyterlab    # DEPRECATED: "ipython[all]" extra removed; use jupyterlab
pip install ipython
pip install bokeh
pip install Flask
pip install sqlalchemy
#pip install mysql-python  # DEPRECATED: Python 2 only, use mysqlclient instead
pip install mysqlclient
pip install psycopg2-binary  # binary wheel avoids needing postgres headers

###############################################################################
# Install IPython Profile
###############################################################################

# DEPRECATED: the .ipython profile static/custom customizations targeted
# IPython Notebook 3.x; Jupyter ignores them. Kept in init/ as a record.
#mkdir -p ~/.ipython
#cp -r init/profile_default/ ~/.ipython/profile_default

echo "------------------------------"
echo "Script completed."
echo "Usage: workon py3-data for Python3"
echo "Usage: jupyter lab to start notebooks"
