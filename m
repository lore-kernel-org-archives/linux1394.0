From: a.neundorf-work@gmx.net
MIME-Version: 1.0
References: <Sea1-F1210RnzXotJAa000258a8@hotmail.com>
Subject: Re: samba problem
Message-ID: <8606.1057647289@www64.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul  7 23:55:22 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Saugata Das <saugiveera1@hotmail.com>
Cc: linux1394-devel@lists.sourceforge.net

> We are implementing samba based on the CIFS document. We are stuck with  
> implementing the LOCK_BYTE_RANGE. If the CIFS document is to be referred, 

> then we see that there is no field in this message that indicates if a  
> read/write or unlock message is being sent by the client. So our question 

> is, how does one determine what kind of locking the client has requested. 
>  
> Thanks in advance, 
> Saugata Das 
 
Hi Saugata, 
 
first, this topic seems a bit offtopic for this mailing list. Second, why
don't you use samba ?  It is GPL (or is 
this a problem for you ?) and there went so many work and years into this
software to make it MS 
compatible. If it doesn't do exactly what you want, you are free to hack
samba (but you have to release the 
sources if you release your hacked binary). 
 
Bye 
Alex 
 

-- 
+++ GMX - Mail, Messaging & more  http://www.gmx.net +++

Jetzt ein- oder umsteigen und USB-Speicheruhr als Prämie sichern!




