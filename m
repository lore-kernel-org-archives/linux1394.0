Message-ID: <1063838844.3f68e47c75450@webmail.cheapnet.it>
From: mauri@pop.cheapnet.it
Subject: Re: Troubles with libcam1394
References: <1063791267.3f682aa3dc5b4@webmail.cheapnet.it> <1063803358.3f6859de6934a@webmail.cheapnet.it>
In-Reply-To: <1063803358.3f6859de6934a@webmail.cheapnet.it>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 17 15:49:02 2003
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dan@dennedy.org
Cc: linux1394-devel@lists.sourceforge.net

  
>    
>  An updated examples/grab_color_image.c is in CVS. It takes a --guid=xxxx  
>  option and a filename argument.  
>   
  
I've been testing grab_color_image.  
  
At first I've not been able to make the grab_color_image file. So i swap it  
with grab_gray_image and make it. Sorry for the ignorance, but how was intended  
to work? I did install the libdc1394-0.9.1 and then make the following:  
cvs -d:pserver:anonymous@cvs.sourceforge.net:/cvsroot/libdc1394 login   
cvs -z3 -d:pserver:anonymous@cvs.sourceforge.net:/cvsroot/libdc1394 co  
libdc1394 
and then the make reported many errors. 
  
Anyway... 
I've been testing it for a while and it seems to works. The only problem is 
that you can't connect two cameras on the bus and then ask to grab from  
both without coding something after and before, because the images gets 
overlayed. It's like if the image gets grabbed from both camera at the same 
time. This way the result is obviously unusable. 
  
Did anybody else test it?  
  
Regards,  
Alessandro Mauri 



