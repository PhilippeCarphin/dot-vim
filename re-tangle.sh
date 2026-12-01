this_dir=$(cd -P $(dirname $0) && pwd)
while read _ _ file ; do
    case $file in
        vimconfig.org)		continue ;;
        plugin/*)			continue ;;
        pack/*)				continue ;;
        syntax/sh.vim)		continue ;;
        re-tangle.sh)		continue ;;
    esac
    echo "ERROR: The file '$file' has staged or unstaged modifications" >&2
    exit 1
done < <(git diff --staged --numstat ; git diff --numstat)

# Source of truth p.org-tangle
file=${this_dir}/vimconfig.org
cmd=(emacs --batch -l org --eval "(setq org-src-preserve-indentation t)" "${file}" -f org-babel-tangle "$@");
printf "Emacs batch command : \033[1;32m";
printf "'%s' " "${cmd[@]}";
printf "\033[0m\n";
"${cmd[@]}"
