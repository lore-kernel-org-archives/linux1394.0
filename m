From: a.neundorf-work@gmx.net
MIME-Version: 1.0
References: <3F48F13A.4050201@ict.tuwien.ac.at>
Subject: Re: libraw1394: inconsistent data types
Message-ID: <17755.1061792355@www18.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Aug 24 23:25:09 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

> As Alexander Neudorf pointed out some time ago, there is some  
> inconsistency concerning the data types of arm_tag in libraw1394 (in one  
> place it is an octlet_t, in another an unsigned log). I had a look at  
> this problem and found out, that the same is true for the other tag  
> variables (in raw1394_start_* etc.) It seems that the problem was  
> introduced some years ago, when tag in struct raw1394_request (i. e. in  
> the user-kernel interface) was changed from unsigned long to __u64, but  
> it was left unsigned long (which is a 32 bit unsigned integer for most  
> of us) everywhere else. 
>  
> I tried to fix this problem. The patch is attached. A two comments: 
> 1) Now tag (as well as arm_tag) is a 64 bit integer everywhere.  
 
Very nice :-) 
 
Btw. could you please also have a look at the patches from Alexander Unrau ?

http://sourceforge.net/mailarchive/message.php?msg_id=4308325 
http://sourceforge.net/mailarchive/message.php?msg_id=4279040 
 
If you don't find the patches I have them and can send them to you, if you
want 
to :-) 
 
Bye 
Alex 
 

-- 
COMPUTERBILD 15/03: Premium-e-mail-Dienste im Test
--------------------------------------------------
1. GMX TopMail - Platz 1 und Testsieger!
2. GMX ProMail - Platz 2 und Preis-Qualitätssieger!
3. Arcor - 4. web.de - 5. T-Online - 6. freenet.de - 7. daybyday - 8. e-Post




