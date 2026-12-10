весь терминал
S C:\Users\shahz\develop\ninemice\hse> Set-Content README.md 'Моя лаба"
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
PS C:\Users\shahz\develop\ninemice\hse\git-lab> 