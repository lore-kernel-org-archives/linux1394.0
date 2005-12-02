Message-ID: <4390B378.2030702@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: [PPC] 2.6.14.1: Loading FireWire disk fails. Fix: "modprobe
 ieee1394 disable_irm=1"
References: <20051113235642.37d64de1.akpm@osdl.org> <438D652F.1060603@s5r6.in-berlin.de> <20051202000708.GE5526@conscoop.ottawa.on.ca> <4390022C.7010907@s5r6.in-berlin.de> <43900C53.9050802@s5r6.in-berlin.de> <439074AC.3070307@ai.sri.com>
In-Reply-To: <439074AC.3070307@ai.sri.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec  2 12:52:06 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: linux1394-devel@lists.sourceforge.net

Kurt Konolige wrote:
> I have also come across some AVC devices that do not accept broadcast 
> writes gracefully, i.e., they hang.  If there could be a runtime switch 
> for turning off broadcast writes, that would be great...

Are you sure that write request to the broadcast address caused these 
devices to hang? Or are it merely any write requests to unimplemented 
registers which provoke this?

If don't know this for sure already but have access to affected 
hardware, it would be nice if you could test this either with gscanbus 
or 1394commander or something like that.
-- 
Stefan Richter
-=====-=-=-= ==-- ---=-
http://arcgraph.de/sr/



