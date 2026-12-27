import os, zipfile, datetime
root=os.path.dirname(os.path.abspath(__file__))
folder=os.path.join(root,'backups')
os.makedirs(folder,exist_ok=True)
name='NICA_manual_backup_'+datetime.datetime.now().strftime('%Y%m%d_%H%M%S')+'.zip'
out=os.path.join(folder,name)
with zipfile.ZipFile(out,'w',zipfile.ZIP_DEFLATED) as z:
    for item in ['nica.db','.nica_secret_key']:
        path=os.path.join(root,item)
        if os.path.isfile(path): z.write(path,item)
    for sub in ['student_uploads','recipe_uploads']:
        base=os.path.join(root,sub)
        if os.path.isdir(base):
            for dp,_,files in os.walk(base):
                for fn in files:
                    path=os.path.join(dp,fn); z.write(path,os.path.relpath(path,root))
print(out)
