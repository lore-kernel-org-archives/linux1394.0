Subject: RE: eth1394 link fragmentation
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <A11077E28200D51182EA00D0B77552530566F75D@xin02.india.hp.com>
References: <A11077E28200D51182EA00D0B77552530566F75D@xin02.india.hp.com>
Message-Id: <1048714585.1899.755.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 26 13:37:09 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "KR,RAMAPRASAD   (HP-India,ex2)" <ramaprasad.kr@hp.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Rampi,
Thanks for looking at this!  Unfortunately, I'm still working on some
other stuff at the moment so I can't give your patch the attention that
it deserves right now.  Hopefully others on this list will be able to
look it over and give you more feedback.  Regardless, I will definitely
look at it when I get the chance.

On Wed, 2003-03-26 at 05:45, KR,RAMAPRASAD (HP-India,ex2) wrote:
> Hi Steve,
> 
> Attached is a patch which fixes the problem that you have mentioned and we
> have also tested the fragmentation handling to some extent. Thanks to your
> patch, we only had to change a few small things. Please let me know your
> comments on the changes.
> 
> [We applied your patch to a 845 version from the linux-2.4 branch and worked
> on that code. We are running this on 2.4.20 kernel on x86]
> 
> To test the fragmentation handling part, we forced the max_payload to 500
> and ran ping -s 1000 .... The receiving side is dumping at ping -s 2500...
> We'll debug this further to get that working.
> 
> One unrelated change you will see in that attached patch is
> ether1394_init_bc() function. This is a new function which contains the same
> code from transmit function with respect broadcast_channel initialization.
> The change is that this function is being called in the ether1394_open() as
> well. 

I put that functionality at the start of transmit as basically a hack to
get around a different problem regarding the timing between when a bus
reset occurred that would clear the valid bit of the BROADCAST_CHANNEL
and when the IRM would set the valid bit in the BROADCAST_CHANNEL. 
Ideally, it would be nice to get notified when that bit is set rather
than check on our first transmit.  However, putting an explicit hook in
the ieee1394 core for just this is a very good solution either.

Maybe a tasklet can be created that would run X amount of time after a
bus reset that will check the validity bit and enable the iso receive
stuff.

Also, since ether1394_init_bc() is based on code at the beginning of the
transmit function, why not remove the code at the beginning of transmit
function and call your new function instead.  That way if there is a bug
in that code, you don't have to remember to change it in 2 places and
you reduce code bloat.

> 
> This had to be done as, in the previous case that was being executed only on
> the first transmit. And for some reason, an ARP packet is not being sent out
> on "ifup eth1" => the bc initialization stuff not happening until the first
> ping starts. And in some of our tests when we started simulataneous pings
> from the 2 nodes, we got a crash. Calling that ether1394_init_bc function in
> open as well, seemed to solve that problem. But I am not sure whether that's
> a correct fix. If we can figure out why an ARP is not being sent on ifup,
> then I feel that would be the correct fix.

Calling it in the open should be OK for now, however, this may change. 
When code gets added to put the proper ConfigROM entry in the ConfigROM,
a bus reset will (need to) be generated for the new entry to take
effect.  Initializing the iso channel as the result of a bus reset
action will be better.

As a side note, having the the broadcast channel receive code in eth1394
is actually the wrong place.  There are potentially other protocols that
could make use of GASP format data sent via the broadcast channel.  It
is my intent that GASP reception on the broadcast channel get moved into
the ieee1394 core layer with hooks that a protocol level driver could
use to get its data.  Also, by eventually moving the broadcast channel
data handling to the ieee1394 core layer, it should be easier to hook
into when the validity bit gets set.


> ps: This is the first time I am sending out a patch here. I used "diff
> -Naur" command to generate the patch file. Do let me know whether that's
> correct.

Those options should be fine.  You may want to ensure that you are using
tab characters in the code you change for indenting.  The code you added
uses 4 spaces for each indent level.  The rest of the code is formatted
with tabs stopping at every 8th column (i.e., 8 space tab stops).  (I
personally don't care for tab characters but all the files in the linux
1394 code uses them and its more important to follow existing coding
styles.)

Thanks again for looking at the fragmentation changes.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




