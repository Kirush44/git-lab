весь терминал
PS C:\Users\shahz\develop\ninemice\hse> Set-Content README.md 'Моя лаба"
>> hi 
>>  
>> Get-ChildItem .git -Force
>> fgf'lf[;g'f'
Set-Content : Не удается найти позиционный параметр, принимающий аргумент "lf[".
строка:1 знак:1
+ Set-Content README.md 'Моя лаба"
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidArgument: (:) [Set-Content], ParameterBindingException
    + FullyQualifiedErrorId : PositionalParameterNotFound,Microsoft.PowerShell.Commands.SetContent 
   Command
 
gf : Имя "gf" не распознано как имя командлета, функции, файла сценария или выполняемой программы. 
Проверьте правильность написания имени, а также наличие и правильность пути, после чего повторите п
опытку.
строка:5 знак:9
+ fgf'lf[;g'f'
+         ~~~~
    + CategoryInfo          : ObjectNotFound: (gf:String) [], CommandNotFoundException
    + FullyQualifiedErrorId : CommandNotFoundException
 
PS C:\Users\shahz\develop\ninemice\hse> cd git-lab               
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content README.md "чекаем"           
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Get-ChildItem .git -Force


    Каталог: C:\Users\shahz\develop\ninemice\hse\git-lab\.git


Mode                 LastWriteTime         Length Name                                             
----                 -------------         ------ ----                                             
d-----        10.12.2026     16:14                hooks                                            
d-----        10.12.2026     16:14                info                                             
d-----        10.12.2026     16:14                objects                                          
d-----        10.12.2026     16:14                refs                                             
-a----        10.12.2026     16:15            192 config                                           
-a----        10.12.2026     16:14             73 description                                      
-a----        10.12.2026     16:14             21 HEAD                                             


PS C:\Users\shahz\develop\ninemice\hse\git-lab> Get-Content .git/HEAD
ref: refs/heads/main
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git status
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        README.md

nothing added to commit but untracked files present (use "git add" to track)
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content file1.txt "Первый этап"  
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git add .        
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git status
On branch main

No commits yet

Changes to be committed:
  (use "git rm --cached <file>..." to unstage)
        new file:   README.md
        new file:   file1.txt

PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content file1.txt "Второй шаг"    
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git status
On branch main

No commits yet

Changes to be committed:
  (use "git rm --cached <file>..." to unstage)
        new file:   README.md
        new file:   file1.txt

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   file1.txt

PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content file1.txt "3 versia"     
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git add file1.txt
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content file1.txt "4 versia"      
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git status
On branch main

No commits yet

Changes to be committed:
  (use "git rm --cached <file>..." to unstage)
        new file:   README.md
        new file:   file1.txt

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   file1.txt

PS C:\Users\shahz\develop\ninemice\hse\git-lab> git diff
diff --git a/file1.txt b/file1.txt
index 890127c..739af88 100644
--- a/file1.txt
+++ b/file1.txt
@@ -1 +1 @@
-3 versia
+4 versia
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content .gitignore "*.env"    
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content debug.env "Secretno"             
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git status
On branch main

No commits yet

Changes to be committed:
  (use "git rm --cached <file>..." to unstage)
        new file:   README.md
        new file:   file1.txt

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   file1.txt

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        .gitignore

PS C:\Users\shahz\develop\ninemice\hse\git-lab> git check-ignore -v .env     
.gitignore:1:*.env      .env
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content tracked.log "Something"     
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git add tracked.log
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git commit -m "добоавили неаккуратно секретное | 16:34"
[main (root-commit) b83136c] добоавили неаккуратно секретное | 16:34
 3 files changed, 6 insertions(+)
 create mode 100644 README.md
 create mode 100644 file1.txt
 create mode 100644 tracked.log
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Add-Content .gitignore "tracked.log"
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content tracked.log "noviy"
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git status
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   file1.txt
        modified:   tracked.log

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        .gitignore

no changes added to commit (use "git add" and/or "git commit -a")
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git rm --cached tracked.log
rm 'tracked.log'
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git status
On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
        deleted:    tracked.log

Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
        modified:   file1.txt

Untracked files:
  (use "git add <file>..." to include in what will be committed)
        .gitignore

PS C:\Users\shahz\develop\ninemice\hse\git-lab> git add .
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git commit -m "вроде первый коммит или нет | 16:41"
[main 3c781d7] вроде первый коммит или нет | 16:41
 3 files changed, 3 insertions(+), 2 deletions(-)
 create mode 100644 .gitignore
 delete mode 100644 tracked.log
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content README.md "Тестим тестим"       
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git add .
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git commit -m "Небольшие изменения (+14750 -238002) | 16:42"
[main b7effe1] Небольшие изменения (+14750 -238002) | 16:42
 1 file changed, 1 insertion(+), 4 deletions(-)
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content file2.txt "Глобальный апдейт | 16:43"
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git add .
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git commit -m "Глобальный апдейт | 16:43"
[main 1808759] Глобальный апдейт | 16:43
 1 file changed, 1 insertion(+)
 create mode 100644 file2.txt
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git log --oneline
1808759 (HEAD -> main) Глобальный апдейт | 16:43
b7effe1 Небольшие изменения (+14750 -238002) | 16:42
3c781d7 вроде первый коммит или нет | 16:41
b83136c добоавили неаккуратно секретное | 16:34
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git rev-parse HEAD
1808759886a82da22a7b288c1ec3dd0e77832189
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git cat-file -p HEAD
tree 27aac5144b0584fa2ae9c6db0595a6a03d824e79
parent b7effe1d055047c445d301258023e0a18cc18b97
author Asatullaev <ae.asatullaev.ae@gmail.com> 1796910238 +0300
committer Asatullaev <ae.asatullaev.ae@gmail.com> 1796910238 +0300

Глобальный апдейт | 16:43
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git ls-tree HEAD
100644 blob 1a65b0b36c77ccfb314aa89913d2e8d48cad8388    .gitignore
100644 blob 752039a2d1135aa7af9686ff0c742a698fa29ed0    README.md
100644 blob 739af8873e9446df46aeef7d087b77aaae0ff4e9    file1.txt
100644 blob dc9e679700c631d058b6228779c9770a693fa029    file2.txt
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git cat-file -p "HEAD^{tree}"
100644 blob 1a65b0b36c77ccfb314aa89913d2e8d48cad8388    .gitignore
100644 blob 752039a2d1135aa7af9686ff0c742a698fa29ed0    README.md
100644 blob 739af8873e9446df46aeef7d087b77aaae0ff4e9    file1.txt
100644 blob dc9e679700c631d058b6228779c9770a693fa029    file2.txt
PS C:\Users\shahz\develop\ninemice\hse\git-lab> $blob = (git rev-parse "HEAD:README.md").Trim()
PS C:\Users\shahz\develop\ninemice\hse\git-lab> (git rev-parse "HEAD:README.md").Trim()         
752039a2d1135aa7af9686ff0c742a698fa29ed0
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git cat-file -t 752039a2d1135aa7af9686ff0c742a698fa29ed0
blob
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git cat-file -p 752039a2d1135aa7af9686ff0c742a698fa29ed0
������ ������
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git ls-tree HEAD
100644 blob 1a65b0b36c77ccfb314aa89913d2e8d48cad8388    .gitignore
100644 blob 752039a2d1135aa7af9686ff0c742a698fa29ed0    README.md
100644 blob 739af8873e9446df46aeef7d087b77aaae0ff4e9    file1.txt
100644 blob dc9e679700c631d058b6228779c9770a693fa029    file2.txt
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git add .
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git ls-tree HEAD
100644 blob 1a65b0b36c77ccfb314aa89913d2e8d48cad8388    .gitignore
100644 blob 752039a2d1135aa7af9686ff0c742a698fa29ed0    README.md
100644 blob 739af8873e9446df46aeef7d087b77aaae0ff4e9    file1.txt
100644 blob dc9e679700c631d058b6228779c9770a693fa029    file2.txt
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git hash-object -w README.md
18910c4967ea8a7b9672e09b2a090b112b5b0a0d
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git switch -c feature/merge-demo
Switched to a new branch 'feature/merge-demo'
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content merge-feature.txt "chtoto"                
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git add .
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git commit -m "merge | 16:58"    
[feature/merge-demo bbb890d] merge | 16:58
 2 files changed, 192 insertions(+), 1 deletion(-)
 create mode 100644 merge-feature.txt
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git switch main
Switched to branch 'main'
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content main-note.txt "хозяин ветка"   
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git add .
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git commit -m "опять мэйн"        
[main 01b8d3d] опять мэйн
 1 file changed, 1 insertion(+)
 create mode 100644 main-note.txt
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git merge --no-ff feature/merge-demo -m "mergim"            
Merge made by the 'ort' strategy.
 README.md         | 192 +++++++++++++++++++++++++++++++++++++++++++++++++++++-
 merge-feature.txt |   1 +
 2 files changed, 192 insertions(+), 1 deletion(-)
 create mode 100644 merge-feature.txt
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git switch -c feature/squash     
Switched to a new branch 'feature/squash'
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content squash1.txt "пример"              
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git add .
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git commit -m "новое | 17:00"          
[feature/squash 987b631] новое | 17:00
 1 file changed, 1 insertion(+)
 create mode 100644 squash1.txt
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content squash2.txt "текст"                
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git add .
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git commit -m "Новый текст новой ветки | 17:01"
[feature/squash a591b97] Новый текст новой ветки | 17:01
 1 file changed, 1 insertion(+)
 create mode 100644 squash2.txt
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git switch main
Switched to branch 'main'
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git merge --squash feature/squash-demo
merge: feature/squash-demo - not something we can merge
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git merge --squash feature/squash     
Updating b62f6fb..a591b97
Fast-forward
Squash commit -- not updating HEAD
 squash1.txt | 1 +
 squash2.txt | 1 +
 2 files changed, 2 insertions(+)
 create mode 100644 squash1.txt
 create mode 100644 squash2.txt
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git commit -m "merger again"        
[main 4adafe4] merger again
 2 files changed, 2 insertions(+)
 create mode 100644 squash1.txt
 create mode 100644 squash2.txt
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git log --graph --oneline --decorate --all
* 4adafe4 (HEAD -> main) merger again
| * a591b97 (feature/squash) Новый текст новой ветки | 17:01
| * 987b631 новое | 17:00
|/  
*   b62f6fb mergim
|\  
| * bbb890d (feature/merge-demo) merge | 16:58
* | 01b8d3d опять мэйн
|/  
* 1808759 Глобальный апдейт | 16:43
* b7effe1 Небольшие изменения (+14750 -238002) | 16:42
* 3c781d7 вроде первый коммит или нет | 16:41
* b83136c добоавили неаккуратно секретное | 16:34
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git remote add origin https://github.com/Kirush44/git-lab.git
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git remote -v
origin  https://github.com/Kirush44/git-lab.git (fetch)
origin  https://github.com/Kirush44/git-lab.git (push)
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git push -u origin main
Enumerating objects: 28, done.
Counting objects: 100% (28/28), done.
Delta compression using up to 16 threads
Compressing objects: 100% (18/18), done.
Writing objects: 100% (28/28), 3.92 KiB | 573.00 KiB/s, done.
Total 28 (delta 6), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (6/6), done.
To https://github.com/Kirush44/git-lab.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.
PS C:\Users\shahz\develop\ninemice\hse\git-lab> cd ..
PS C:\Users\shahz\develop\ninemice\hse> git clone https://github.com/Kirush44/git-lab.git git-lab-copy                                   
Cloning into 'git-lab-copy'...
remote: Enumerating objects: 28, done.
remote: Counting objects: 100% (28/28), done.
remote: Compressing objects: 100% (12/12), done.
remote: Total 28 (delta 6), reused 28 (delta 6), pack-reused 0 (from 0)
Receiving objects: 100% (28/28), done.
Resolving deltas: 100% (6/6), done.
PS C:\Users\shahz\develop\ninemice\hse> cd git-lab
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content first-copy.txt "Uniq comit dlya originalnoi papki"
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git add .
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git commit -m "how dilite gihub fmor ineret"  
[main 723a046] how dilite gihub fmor ineret
 2 files changed, 112 insertions(+), 1 deletion(-)
 create mode 100644 first-copy.txt
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git push
Enumerating objects: 6, done.
Counting objects: 100% (6/6), done.
Delta compression using up to 16 threads
Compressing objects: 100% (3/3), done.
Writing objects: 100% (4/4), 1.86 KiB | 1.86 MiB/s, done.
Total 4 (delta 2), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (2/2), completed with 2 local objects.
To https://github.com/Kirush44/git-lab.git
   4adafe4..723a046  main -> main
PS C:\Users\shahz\develop\ninemice\hse\git-lab> cd ..\git-lab-copy
PS C:\Users\shahz\develop\ninemice\hse\git-lab-copy> git fetch origin
remote: Enumerating objects: 6, done.
remote: Counting objects: 100% (6/6), done.
remote: Compressing objects: 100% (1/1), done.
remote: Total 4 (delta 2), reused 4 (delta 2), pack-reused 0 (from 0)
Unpacking objects: 100% (4/4), 1.84 KiB | 171.00 KiB/s, done.
From https://github.com/Kirush44/git-lab
   4adafe4..723a046  main       -> origin/main
PS C:\Users\shahz\develop\ninemice\hse\git-lab-copy> git status -sb
## main...origin/main [behind 1]
PS C:\Users\shahz\develop\ninemice\hse\git-lab-copy> git log --oneline main..origin/main
723a046 (origin/main, origin/HEAD) how dilite gihub fmor ineret
PS C:\Users\shahz\develop\ninemice\hse\git-lab-copy> git pull --ff-only
Updating 4adafe4..723a046
Fast-forward
 README.md      | 112 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++-
 first-copy.txt |   1 +
 2 files changed, 112 insertions(+), 1 deletion(-)
 create mode 100644 first-copy.txt
PS C:\Users\shahz\develop\ninemice\hse\git-lab-copy> git status
On branch main
Your branch is up to date with 'origin/main'.

nothing to commit, working tree clean
PS C:\Users\shahz\develop\ninemice\hse\git-lab-copy> mkdir .github


    Каталог: C:\Users\shahz\develop\ninemice\hse\git-lab-copy


Mode                 LastWriteTime         Length Name                                                                                     
----                 -------------         ------ ----                                                                                     
d-----        10.12.2026     17:16                .github                                                                                  


PS C:\Users\shahz\develop\ninemice\hse\git-lab-copy> .github/pull_request_template.md
.github/pull_request_template.md : Имя ".github/pull_request_template.md" не распознано как имя командлета, функции, файла сценария или вып
олняемой программы. Проверьте правильность написания имени, а также наличие и правильность пути, после чего повторите попытку.
строка:1 знак:1
+ .github/pull_request_template.md
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : ObjectNotFound: (.github/pull_request_template.md:String) [], CommandNotFoundException
    + FullyQualifiedErrorId : CommandNotFoundException
 
PS C:\Users\shahz\develop\ninemice\hse\git-lab-copy> ../git-lab
../git-lab : Имя "../git-lab" не распознано как имя командлета, функции, файла сценария или выполняемой программы. Проверьте правильность н
аписания имени, а также наличие и правильность пути, после чего повторите попытку.
строка:1 знак:1
+ ../git-lab
+ ~~~~~~~~~~
    + CategoryInfo          : ObjectNotFound: (../git-lab:String) [], CommandNotFoundException
    + FullyQualifiedErrorId : CommandNotFoundException
 
PS C:\Users\shahz\develop\ninemice\hse\git-lab-copy> cd ../git-lab
PS C:\Users\shahz\develop\ninemice\hse\git-lab> cd ..
PS C:\Users\shahz\develop\ninemice\hse> mkdir .github\workflows


    Каталог: C:\Users\shahz\develop\ninemice\hse\.github


Mode                 LastWriteTime         Length Name                                                                                     
----                 -------------         ------ ----                                                                                     
d-----        10.12.2026     17:27                workflows                                                                                


PS C:\Users\shahz\develop\ninemice\hse> git add .      
fatal: detected dubious ownership in repository at 'C:/'
'C:/' is owned by:
        NT SERVICE/TrustedInstaller (S-1-5-80-956008885-3418522649-1831038044-1853292631-2271478464)
but the current user is:
        MACAN/shahz (S-1-5-21-708259453-3131353536-2742743452-1003)
To add an exception for this directory, call:

        git config --global --add safe.directory C:/
PS C:\Users\shahz\develop\ninemice\hse> cd git-lab
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git add .
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git commit "some | 17:29"
error: pathspec 'some | 17:29' did not match any file(s) known to git
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git commit -m "some | 17:29"
[main 47c7954] some | 17:29
 2 files changed, 35 insertions(+)
 create mode 100644 .github/pull_request_template.md
 create mode 100644 .github/workflows/ci.yml
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git push
Enumerating objects: 7, done.
Counting objects: 100% (7/7), done.
Delta compression using up to 16 threads
Compressing objects: 100% (5/5), done.
Writing objects: 100% (6/6), 729 bytes | 729.00 KiB/s, done.
Total 6 (delta 1), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (1/1), completed with 1 local object.
To https://github.com/Kirush44/git-lab.git
   723a046..47c7954  main -> main
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git switch -c test/pr-template
Switched to a new branch 'test/pr-template'
PS C:\Users\shahz\develop\ninemice\hse\git-lab> Set-Content test.txt "Тестим"                       
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git add .
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git commit -m "Тестинг | 17:31"           
[test/pr-template 9cf74b8] Тестинг | 17:31
 1 file changed, 1 insertion(+)
 create mode 100644 test.txt
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git push -u origin test/pr-template
Enumerating objects: 4, done.
Counting objects: 100% (4/4), done.
Delta compression using up to 16 threads
Compressing objects: 100% (2/2), done.
Writing objects: 100% (3/3), 298 bytes | 298.00 KiB/s, done.
Total 3 (delta 1), reused 0 (delta 0), pack-reused 0 (from 0)
remote: Resolving deltas: 100% (1/1), completed with 1 local object.
remote: 
remote: Create a pull request for 'test/pr-template' on GitHub by visiting:
remote:      https://github.com/Kirush44/git-lab/pull/new/test/pr-template
remote: 
To https://github.com/Kirush44/git-lab.git
 * [new branch]      test/pr-template -> test/pr-template
branch 'test/pr-template' set up to track 'origin/test/pr-template'.
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git switch main
Switched to branch 'main'
Your branch is up to date with 'origin/main'.
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git pull --ff-only
Already up to date.
PS C:\Users\shahz\develop\ninemice\hse\git-lab> 
PS C:\Users\shahz\develop\ninemice\hse\git-lab> git switch -c feature/issue-1
Switched to a new branch 'feature/issue-1'
PS C:\Users\shahz\develop\ninemice\hse\git-lab>    