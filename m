From: a.neundorf-work@gmx.net
MIME-Version: 1.0
References: <3F677A8E.6050102@ict.tuwien.ac.at>
Subject: Re: state of arm_[gs]et_buf() and iso recv mode patches ?
Message-ID: <16531.1063778667@www67.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 16 23:05:10 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> a.neundorf-work@gmx.net wrote: 
> > Hi,  
> >   
> > what's the state of the patches of Alxander Unrau (raw1394_arm_set_buf()

> > and raw1394_arm_get_buf()), for setting/getting the contents on an 
> > arm-mapped  
> > memory area ? As far as I remember there was consensus that they should 
> > be committed into svn. Will it happen ?  
>  
> IIRC there was a patch containing two parts: The set/get_buf functions  
> and some mmap code. I think there was consensus to include the first  
> part, but not yet for the second (more invasive) part.  
 
Yes, I had the same impression. Do I really have to split the patch in two
parts and send it again ? 
I mean, it's trivial to apply the set/get_buf functions manually to the
sources. 
 
> But nobody  
> submitted a separate patch containing only the first part. Furthermore  
> IIRC the patch introduced ioctls (instead of write system calls) for the  
> get/set function, which does not fit well into the architecture of  
> libraw1394. 
 
Well, for me it simply works. I don't really care whether it uses ioctl()'s
or something else. 
  
> > How is the work with the two iso receive modes going ? (OHCI  
> > packet-per-buffer vs. BUFFER_FILL).  I think there was a mail that there

> > is no equivalent for lynx cards. 
>  
> For pcilynx cards we only could simulate this in software. 
 
Dan ? 
 
Bye 
Alex 
 

-- 
+++ GMX - die erste Adresse für Mail, Message, More! +++

Getestet von Stiftung Warentest: GMX FreeMail (GUT), GMX ProMail (GUT)
(Heft 9/03 - 23 e-mail-Tarife: 6 gut, 12 befriedigend, 5 ausreichend)

Jetzt selbst kostenlos testen: http://www.gmx.net




