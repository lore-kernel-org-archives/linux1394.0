Message-ID: <4250F87D.9060800@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] firmware version
References: <424D4F42.3000701@joow.be> <200504020043.35461.wagi@monom.org> <424E5F49.50908@joow.be> <20050404031822.GE1111@conscoop.ottawa.on.ca>
In-Reply-To: <20050404031822.GE1111@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  4 01:19:12 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: freebob-devel@lists.sourceforge.net, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

One way or another, the freebob backend stops working when upgrading 
ieee1394 to a version higher than SVN1270.
I didn't do any bug-spotting, I just tracked the maximum svn I could use.

The svn log for 1271 shows that there have been some changes regarding 
DMA on ohci1394.c, so I assume it has something to do with that. This 
also seems a rather large update, so maybe there is still something 
wrong with it.

But I can't give you any details for the moment. I'll try and see if I 
can pin down this problem somewhat more specific, but that might take a 
while. If I remeber correctly it system stopped receiving the ISO 
stream. Other stuff still works (FCP, async, ...). I also noticed that 
the interrupt counter (/proc/interrupts) for ohci1394 doesn't increase 
when receiving an ISO stream with rev 1273. With older versions it does, 
as I would expect. It might be a higher level problem too, I don't know 
how I can figure out if it is.

I use kernel 2.6.11.6 on an AMD AthlonXP / nForce2 with the built in 
nForce2 FW port. This week I might be able to test it on some other HW 
(laptop and other FW card)

Pieter

PS: I attached a test program that I use to see if basic ISO operation 
works. The libiec61883 CMP procedures are meant to make the attached 
device send out an ISO stream.

PPS: some version combinations I tested:

using: ieee1394 svn rev 1241, raw1394 svn rev 152, iec61883 svn rev 50 : 
OK, test program uses old CMP (situation before the update)
using: ieee1394 svn rev 1241, raw1394 svn rev 154, iec61883 svn rev 51 : 
OK, test program uses old CMP
using: ieee1394 svn rev 1241, raw1394 svn rev 154, iec61883 svn rev 52 : 
OK, test program uses new CMP
using: ieee1394 svn rev 1241, raw1394 svn rev 154, iec61883 svn rev 53 : 
OK, test program uses new CMP
using: ieee1394 svn rev 1273, raw1394 svn rev 152, iec61883 svn rev 50 : 
not ok
using: ieee1394 svn rev 1273, raw1394 svn rev 154, iec61883 svn rev 53 : 
not ok
using: ieee1394 svn rev 1270, raw1394 svn rev 152, iec61883 svn rev 50 : 
OK, test program uses old CMP
using: ieee1394 svn rev 1270, raw1394 svn rev 154, iec61883 svn rev 53 : 
OK, test program uses new CMP


Jody McIntyre wrote:

>On Sat, Apr 02, 2005 at 11:00:57AM +0200, Pieter Palmers wrote:
>  
>
>>[...]
>>
>>PS: don't upgrade to ieee1394 SNV > 1270, it is broken
>>    
>>
>
>In what way?  Does 1270 work for you?  1273 will be in kernel 2.6.12
>unless I do something about it soon, so I'm a bit concerned by your
>statement.
>
>Jody
>
>  
>




