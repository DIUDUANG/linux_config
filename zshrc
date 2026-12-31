# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

fastfetch #打开终端就显示信息

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="random"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change the frequency the auto-updater is run (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line to set how old an update must be before it's applied, manually or via the auto-updater (in days).
# zstyle ':omz:update' cooldown 10

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git)

source $ZSH/oh-my-zsh.sh

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='nvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch $(uname -m)"

# Set personal aliases, overriding those provided by Oh My Zsh libs,
# plugins, and themes. Aliases can be placed here, though Oh My Zsh
# users are encouraged to define aliases within a top-level file in
# the $ZSH_CUSTOM folder, with .zsh extension. Examples:
# - $ZSH_CUSTOM/aliases.zsh
# - $ZSH_CUSTOM/macos.zsh
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

alias lu="light -A 20"
alias li="light -U 20"
#export GTK_IM_MODULE=fcitx
export QT_IM_MODULE=fcitx
export XMODIFIERS=@im=fcitx
export SDL_IM_MODULE=fcitx
export DEEPSEEK_API_KEY="*************************"

#shell脚本内宏定义
GEMINI_MODEL_LITE=("--model" "gemini-flash-lite-latest" "--stream=false")

#gemini设置
export PATH="$HOME/.local/bin:/usr/sbin:$PATH"
export GEMINI_API_KEY="************************"
_gemini_func_text(){
    echo -e "=====\033[36m\033[40mTEXT\033[0m====="
    gemini-api ${GEMINI_MODEL_LITE[@]} generate $@ | glow
}

alias ge=_gemini_func_text
alias g=gemini-api 

#gemini专业翻译man命令
_gemini_man_translate(){
    echo -e "=====\033[34m\033[40m↓↓$1的man手册↓↓\033[0m====="
    gemini-api ${GEMINI_MODEL_LITE[@]} generate "翻译并保持原格式 $(man $@)"
}
alias gman=_gemini_man_translate

#终端pdf阅读器
alias pdf=mupdf

#ranger改名
alias r=ranger

#yazi改名
alias y=yazi

#batcat改名
alias bat=batcat

#查询天气
_weather_know(){
    if [ $# -eq 0 ]; then
        curl "https://wttr.in/TaizhouJiaojiang?m"
    else
        curl "https://wttr.in/$1?m"
    fi
}

alias tq=_weather_know

#蓝牙开关切换(依赖bluetoothctl)
_bluetoothctl_toggle(){
    if [ $(bluetoothctl show | grep "PowerState: off" | wc -l)  -eq 1 ]; then
        bluetoothctl power on
    else
        bluetoothctl power off 
    fi
}

#自定义PATH
PATH=$PATH:/usr/libexec

#deepseek对话
_deekseek_func_text(){
    curl https://api.deepseek.com/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${DEEPSEEK_API_KEY}" \
  -d '{
        "model": "deepseek-flash",
        "messages": [
          {"role": "user", "content": $@}
        ],
        "thinking": {"type": "enabled"},
        "reasoning_effort": "high",
        "stream": false
      }'
}

#设定neovim别名
alias nm=nvim
alias vim=nvim
alias vi=nvim

#export HTTP_PROXY=socks5h://127.0.0.1:10808
#export HTTPS_PROXY=socks5h://127.0.0.1:10808
#export ALL_PROXY=socks5h://127.0.0.1:10808
#export NO_PROXY="localhost,127.0.0.1,::1"



#取消xray端口重定向
proxy_off() {
    unset HTTP_PROXY
    unset HTTPS_PROXY
    unset ALL_PROXY
    unset NO_PROXY
}


#xray端口重定向
proxy_on() {
    export HTTP_PROXY=socks5h://127.0.0.1:10808
    export HTTPS_PROXY=socks5h://127.0.0.1:10808
    export ALL_PROXY=socks5h://127.0.0.1:10808
    export NO_PROXY="localhost,127.0.0.1,::1"
}

#cnmplayer_on tui音乐播放器启动
mu() {
    niri msg action set-window-height 800
    proxy_off && cnmplayer
}

#aptD自动寻找依赖并缓存apt源软件
aptD() {
    #生成缓存文件temp.base
    sudo apt-cache depends --recurse --no-suggests --no-conflicts --no-breaks --no-replaces --no-enhances  $1 | grep "^\w" >> temp.base
    #下载软件以及依赖包
    sudo apt download $(cat temp.base) && rm -rf temp.base
}

#开机自动启动niri
if [ -z "$DISPLAY" ] && [ -z "$WAYLAND_DISPLAY" ] && [ "$(tty)" = "/dev/tty1" ]; then
    exec niri-session
fi
