Message-ID: <4390C494.4080507@ai.sri.com>
From: Kurt Konolige <konolige@AI.SRI.COM>
MIME-Version: 1.0
Subject: Broadcast writes and AVC devices
References: <20051113235642.37d64de1.akpm@osdl.org> <438D652F.1060603@s5r6.in-berlin.de> <20051202000708.GE5526@conscoop.ottawa.on.ca> <4390022C.7010907@s5r6.in-berlin.de> <43900C53.9050802@s5r6.in-berlin.de> <439074AC.3070307@ai.sri.com> <4390B378.2030702@s5r6.in-berlin.de>
In-Reply-To: <4390B378.2030702@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec  2 14:04:02 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan, I've had this problem for several years, ever since the IEEE1394 
drivers started doing broadcast writes (BTW, MSW doesn't seem to do 
them).  I have to patch the drivers (nodemgr.c) to get rid of broadcast 
writes; I've done printk tests to verify this is where the device hangs. 
  It's also been verified by the company that makes the devices.  This 
is just one device, so I don't know if others might also be affected.

Cheers --Kurt

Stefan Richter wrote:
> Kurt Konolige wrote:
> 
>> I have also come across some AVC devices that do not accept broadcast 
>> writes gracefully, i.e., they hang.  If there could be a runtime 
>> switch for turning off broadcast writes, that would be great...
> 
> 
> Are you sure that write request to the broadcast address caused these 
> devices to hang? Or are it merely any write requests to unimplemented 
> registers which provoke this?
> 
> If don't know this for sure already but have access to affected 
> hardware, it would be nice if you could test this either with gscanbus 
> or 1394commander or something like that.



