Message-Id: <200406011839.i51IdL6R015182@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: bad interaction with net driver? (Fwd: Re: sbp2 fetch agent reset
 errors.)
MIME-Version: 1.0
Content-Type: MULTIPART/mixed; BOUNDARY="-1463798016-1804289383-1086115328=:13296"
Content-Transfer-Encoding: BINARY
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun  1 11:43:42 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

---1463798016-1804289383-1086115328=:13296
Content-Type: TEXT/plain; charset=us-ascii

Hello all,

here is a report from linux1394-user about kernel 2.4.24 on
RedHat 7.3. Kernel 2.4.26 was also tested with same symptoms.
It is a dual CPU machine. More descriptions are in the initial
post from May 17:
http://marc.theaimsgroup.com/?l=linux1394-user&m=108475467729844&w=2
The problem occurs a bit less frequent with sbp2_serialize_io=1.

Melinda Taylor wrote:
> May 17 09:36:11 astro kernel: kernel BUG at slab.c:815! (see the 
> complete error message below) and the whole system becomes unstable and 
> eventually crashes.
It vanished when the 3c59x driver module was unloaded before any
1394 related operation.
-- 
Stefan Richter
-=====-=-=-- -==- ----=
http://arcgraph.de/sr/

---1463798016-1804289383-1086115328=:13296
Content-Type: MESSAGE/rfc822
Content-Description: Forwarded message

Return-Path: <linux1394-user-admin@lists.sourceforge.net>
X-Sieve: CMU Sieve 2.2
X-Envelope-From: linux1394-user-admin@lists.sourceforge.net
X-Envelope-To: <stefanr@s5r6.in-berlin.de>
Message-ID: <40B53856.3090505@bat.phys.unsw.edu.au>
From: Melinda Taylor <melinda@bat.phys.unsw.edu.au>
User-Agent: Mozilla Thunderbird 0.5 (Windows/20040207)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: linux1394-user@lists.sourceforge.net
Subject: Re: sbp2 fetch agent reset errors.
References: <200405172110.i4HLAJBN021466@einhorn.in-berlin.de>
In-Reply-To: <200405172110.i4HLAJBN021466@einhorn.in-berlin.de>
X-Spam-Checker-Version: SpamAssassin 2.61 (1.212.2.1-2003-12-09-exp) on 
	magellan.phys.unsw.edu.au
X-Spam-Report: Spam Filtering performed by sourceforge.net.
	See http://spamassassin.org/tag/ for more details.
	Report problems to http://sf.net/tracker/?func=add&group_id=1&atid=200001
Sender: linux1394-user-admin@lists.sourceforge.net
Errors-To: linux1394-user-admin@lists.sourceforge.net
X-BeenThere: linux1394-user@lists.sourceforge.net
X-Mailman-Version: 2.0.9-sf.net
Precedence: bulk
List-Unsubscribe: <https://lists.sourceforge.net/lists/listinfo/linux1394-user>,
	<mailto:linux1394-user-request@lists.sourceforge.net?subject=unsubscribe>
List-Id: Linux IEEE 1394 user discussion list <linux1394-user.lists.sourceforge.net>
List-Post: <mailto:linux1394-user@lists.sourceforge.net>
List-Help: <mailto:linux1394-user-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/linux1394-user>,
	<mailto:linux1394-user-request@lists.sourceforge.net?subject=subscribe>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum=linux1394-user>
X-Original-Date: Thu, 27 May 2004 10:37:42 +1000
Date: Thu, 27 May 2004 10:37:42 +1000
X-Scanned-By: MIMEDefang 2.41
Status: RO
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit



Stefan Richter wrote:

>On 17 May, Melinda Taylor wrote:
>  
>
>>I am running redhat 7.3 and kernel 2.4.24 [...]
>>May 17 10:10:04 astro kernel: ieee1394: sbp2: aborting sbp2 command
>>    
>>
>
>In some cases, "modprobe sbp2 sbp2_serialize_io=1" helped to
>avoid such errors.
>  
>
>>I was experimenting on friday night and it seems that if I disable the 
>>ethernet interface I don't get these errors?
>>Does it seem likely that ethernet activity could be causing these errors 
>>give that they don't even share an interrupt?
>>    
>>
>
>Assumed the hardware is reliable, that would indicate a serious
>kernel bug. Maybe some kernel memory gets intermixed between the
>ethernet driver and the ieee1394 driver...?
>  
>

Stefan, further to this comment I have done some more investigating.

I turned of the NIC and did a backup that 98% successfull. The firewire
device did eventually time out though.
I rebooted and disabled the NIC and unloaded the network device module
3c59x and the backup
completed successfully. Not one error.

I then reloaded the 3c59c module and enabled the eth interface and tried
to backup again.
Again I got the sbp2 timeout errors. I umount the disks. Unloaded the
ochi1394 and sbp2 modules but when I tried to remove the ieee1394 module
(rmmod ieee1394), I recieved the message:

May 27 08:27:47 astro kernel: kmem_cache_destroy: Can't free all objects
c3429788
May 27 08:30:06 astro kernel: kernel BUG at slab.c:815!
May 27 08:30:06 astro kernel: invalid operand: 0000
May 27 08:30:06 astro kernel: CPU:    0
May 27 08:30:06 astro kernel: EIP:
0010:[kmem_cache_create+763/848]    Not tainted
May 27 08:30:06 astro kernel: EIP:    0010:[<c01347bb>]    Not tainted
May 27 08:30:06 astro kernel: EFLAGS: 00010246
May 27 08:30:06 astro kernel: eax: 00000000   ebx: c7da6f48   ecx:
c34297f4   edx: f56abfb4
May 27 08:30:06 astro kernel: esi: c34297ec   edi: f8e29bd9   ebp:
c34297f4   esp: c7779ec8
May 27 08:30:06 astro kernel: ds: 0018   es: 0018   ss: 0018
May 27 08:30:06 astro kernel: Process insmod (pid: 15087,
stackpage=c7779000)
May 27 08:30:06 astro kernel: Stack: c7779ecc 00000004 f8e1d000 00000000
00000000 00000060 f8e1e9f4 f8e29bcd
May 27 08:30:06 astro kernel:        00000064 00000040 00000000 00000000
00000000 c011d8e5 f8e4ef80 00000000
May 27 08:30:06 astro kernel:        40055428 c88f7000 00023420 00031f80
c7da6000 00000246 ffffffea 00000008
May 27 08:30:06 astro kernel: Call Trace:    [<f8e1e9f4>] [<f8e29bcd>]
[sys_init_module+1525/1760] [<f8e4ef80>] [timer_bh+681/1008]
May 27 08:30:06 astro kernel: Call Trace:    [<f8e1e9f4>] [<f8e29bcd>]
[<c011d8e5>] [<f8e4ef80>] [<c01251f9>]
May 27 08:30:06 astro kernel:   [<f8e1d060>] [system_call+51/56]
May 27 08:30:06 astro kernel:   [<f8e1d060>] [<c0108be3>]
May 27 08:30:06 astro kernel:
May 27 08:30:06 astro kernel: Code: 0f 0b 2f 03 cd a9 23 c0 89 d1 8b 01
89 c2 0f 0d 02 81 f9 6c


I thought this might be important so am forwarding it to you.

Tonight I am going to disable the onboard etherenet controller (3Com
Corporation 3c980-TX 10/100baseTX NIC [Python-T] (rev 78))
and install a Dlink DFE-530TX etherenet controller that uses the
via-rhine module. I'll compile a fresh kernel without the 3c59x module.

Two questions if I may:

i)  As far as firewire stability is concerned are there any differences
between the 2.4.24 kernel and 2.4.26 kernel.
ii) Also if I download the 2.4.26 kernel from kernel .org do I still
need to apply the Subversion snapshot tarballs at
http://www.linux1394.org/viewcvs/ieee1394/branches/linux-2.4.tar.gz?view=tar

Than ks,

Melinda











-------------------------------------------------------
This SF.Net email is sponsored by: Oracle 10g
Get certified on the hottest thing ever to hit the market... Oracle 10g. 
Take an Oracle 10g class now, and we'll give you the exam FREE.
http://ads.osdn.com/?ad_id=3149&alloc_id=8166&op=click
_______________________________________________
mailing list Linux1394-user@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-user

---1463798016-1804289383-1086115328=:13296--



