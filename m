From: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Reply-To: =?ISO-8859-15?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Message-ID: <211731880.20031124202227@php-site.de>
Subject: Re: asynchronous read and notification
In-Reply-To: <26753.1069657577@www62.gmx.net>
References: <150179692684.20031121195946@php-site.de>
 <26753.1069657577@www62.gmx.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 24 11:23:09 2003
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Alexander Neundorf <a.neundorf-work@gmx.net>

Hi Alexander,

First of all, I want to tank you for your fast and precise answer. It
helped me very much.

>> Scince  2 days I am evaluating the IEEE1394 subsystem for Linux. Thanx
>> to  all  of  you.  Actually,  I  am trying to get data from a IEEE1394
>> device  via  asynchronous calls. I could find so much about isochonous
>> stuff  but  not  for  async.  My  main  problem  is  how to register a
>> message/callback/signal in the libraw (0.0.10) to signalize my a block
>> transfer.  And after that I would like to read this block normally, it
>> should   be   2K  with  my  device  -->  so  I  don't  ran  into  this
>> large-block-arm bug (probably, it's fixed in 0.0.10).

> Yes, this is fixed with current version from svn, I'm not sure about 0.0.10.

I do think so too.
 
>> With  isochron it should be no problem to do all this. Currently, I
>> realized to send a block via libraw1394. Everything works fine even
>> the FCP_COMMANDs. I read all articles on the page linux1394.org and
>> all messages here in this mailing list to asynchronous transfer but
>> I did succeed. If you could give me a hint or a small piece of code
>> or  just  the function names that are used to do such thing I would
>> be very happy ;)
 
> You have to use the arm (address range mapping) functions.
> raw1394_arm_register() to create an address space where you device can
> write to, and raw1394_arm_unregister().

Ok, but there is a new problem. In my opinion every IEEE1394 node has
an address space but the "ARM" functions are used for one controller.
How do I specify a address range for one Node?
Furthermore, I am a bit confused by the IEEE1394 standard because I
don't know where the external accessible address space is. Some papers
say it is at 0x3C+ IEEE1394address and some it is at 0x8000 + IEEE1394address.
Assuming, I set the IEEE 1394 address in my firewire device to 0x10000000
(That's proved ;). So my device is sending packets to this address. Where
can I find this buffer?

I though raw1394_arm_register handles this.

example:
raw1394_arm_register(handle, 0x10000000 /*example IEEE1394 address*/,
0x000000FF /* example buffer length */, mybuffer, ...)

So,   I   tried   this  but  nothing  happens.  Actually,  I  used  an
arm_tag_handler to visualize all arm accesses.

> You can get the complete buffer after everything has been written using
> raw1394_arm_get_buffer() (only in current svn libraw1394 and ieee1394 for
> kernel 2.6, I will provide a patch for 2.4 soon), and you will be notified
> for each 
> write action from the device via the arm_tag_handler which you have to set
> (using raw1394_set_arm_tag_handler()).

That's great to have a get__buffer() function, but shouldn't I be able
to handle this by my own with the arm_tag_handler?
 
> Unfortunately there isn't much documentation or example programs available.

Yes,  but  it is a voluntary project. If I have time maybe I can write
down  my  first  impressions  and  could provide some demo code :) But
first of all, I need to understand what I am doing wrong.

 
yours
Matthias





