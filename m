From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <150179692684.20031121195946@php-site.de>
Subject: Re: asynchronous read and notification
Message-ID: <26753.1069657577@www62.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 23 23:07:02 2003
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>, Matthias =?ISO-8859-1?Q?H=E4nel?= <matthias@php-site.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Matthias, 
 
> Hi Linux1394-Group, 
>  
> Scince  2 days I am evaluating the IEEE1394 subsystem for Linux. Thanx 
> to  all  of  you.  Actually,  I  am trying to get data from a IEEE1394 
> device  via  asynchronous calls. I could find so much about isochonous 
> stuff  but  not  for  async.  My  main  problem  is  how to register a 
> message/callback/signal in the libraw (0.0.10) to signalize my a block 
> transfer.  And after that I would like to read this block normally, it 
> should   be   2K  with  my  device  -->  so  I  don't  ran  into  this 
> large-block-arm bug (probably, it's fixed in 0.0.10).  
 
Yes, this is fixed with current version from svn, I'm not sure about 0.0.10.

 
> With isochron it 
> should  be  no problem to do all this. Currently, I realized to send a 
> block via libraw1394. Everything works fine even the FCP_COMMANDs. 
> I read all articles on the page linux1394.org and all messages here in 
> this mailing list to asynchronous transfer but I did succeed. If you 
> could give me a hint or a small piece of code or just the function 
> names that are used to do such thing I would be very happy ;) 
 
You have to use the arm (address range mapping) functions. 
raw1394_arm_register() to create an address space where you device can 
write to, and raw1394_arm_unregister(). 
You can get the complete buffer after everything has been written using 
raw1394_arm_get_buffer() (only in current svn libraw1394 and ieee1394 for 
kernel 2.6, I will provide a patch for 2.4 soon), and you will be notified
for each 
write action from the device via the arm_tag_handler which you have to set 
(using raw1394_set_arm_tag_handler()). 
 
Unfortunately there isn't much documentation or example programs available. 
 
Bye 
Alex 
 

-- 
GMX Weihnachts-Special: Seychellen-Traumreise zu gewinnen!

Rentier entlaufen. Finden Sie Rudolph! Als Belohnung winken
tolle Preise. http://www.gmx.net/de/cgi/specialmail/

+++ GMX - die erste Adresse für Mail, Message, More! +++




