export PATH=/opt/homebrew/bin:$PATH
export JAVA_HOME=/Library/Java/JavaVirtualMachines/zulu-17.jdk/Contents/Home
PROMPT='%B%F{magenta}%3~  $ %f%b'
# To access pdm in the system
export PATH=/Users/pranavrai/Library/Python/3.13/bin:$PATH
# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/opt/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/anaconda3/etc/profile.d/conda.sh" ]; then
        . "/opt/anaconda3/etc/profile.d/conda.sh"
    else
        export PATH="/opt/anaconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

conda deactivate


# Function to create and setup a Python virtual environment
# Add this to your .zshrc or .zsh_functions file

function setup_venv() {
  # First deactivate any active virtual environments (conda or otherwise)
  if [[ -n "$VIRTUAL_ENV" ]]; then
    echo "Deactivating current Python virtual environment..."
    deactivate 2>/dev/null
  fi
  
  # Deactivate conda environment if active
  if [[ -n "$CONDA_DEFAULT_ENV" ]]; then
    echo "Deactivating conda environment..."
    conda deactivate 2>/dev/null
  fi

  echo "📦 Creating virtual environment..."
  python3 -m venv .venv
  
  echo "🔌 Activating virtual environment..."
  source .venv/bin/activate
  
  echo "⬆️  Upgrading pip..."
  pip install --upgrade pip
  
  if [ -f "requirements.txt" ]; then
    echo "📥 Installing requirements from requirements.txt..."
    pip install -r requirements.txt
    echo "✅ Virtual environment setup complete!"
  else
    echo "⚠️  No requirements.txt found. Virtual environment is ready but no packages were installed."
  fi
}

alias la="ls -alh"
alias ll="ls -lh"
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias gs="git status"
alias gl="git log"
alias gd="git diff"
alias ga="git add"
alias gu="git add -u"
# Function for readlink -f with default to current directory
rlf() {
    if [ $# -eq 0 ]; then
        readlink -f "$(pwd)"
    else
        readlink -f "$@"
    fi
}
