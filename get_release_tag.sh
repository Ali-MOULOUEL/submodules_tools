#!/bin/sh

error() { printf "\e[31m%s\e[0m\n" "$*" >&2; }
die() { error "$*"; exit 1; }

# Looking for a git repository
if ! msg=$(git rev-parse --git-dir 2>&1)
then
    die "$msg"
fi

# Looking for a commit of merge
merge_commit=$(git rev-list --merges HEAD -n 1 --parents | cut -d ' ' -f1)

# Not found
if [ -z "${merge_commit}" ]
then
    die 'Merge commit not found'
fi

# Extract tag from the commit message
tag_from_message=$(git rev-list --format=%B --max-count=1 "$merge_commit" | grep 'Merge tag' | cut -d "'" -f2)

# Not found
if [ -z "${tag_from_message}" ]
then
    die "Expecting merge commit message: \"Merge tag 'XXX' into YYY\""
fi

# Looking for parents of the merge commit
parents_merge_commit=$(git rev-list --merges HEAD -n 1 --parents | cut -d ' ' -f2-)

secure_tag=""

# Looking for the tag in the parent branches
for commit in $parents_merge_commit
do
    git branch -r --list origin/master --contains "$commit" | grep -q origin/master || continue
    tag=$(git describe --tags --exact-match --abbrev=0 "$commit" 2> /dev/null) || continue
    if test "$tag" = "$tag_from_message"
    then
        secure_tag="$tag"
        break;
    fi
done

echo "$secure_tag"

exit 0
