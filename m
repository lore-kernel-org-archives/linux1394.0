Message-ID: <404E4A3B.7000908@bitplanet.net>
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
References: <20040301041558.GJ1078@phunnypharm.org>	 <40438FC3.60009@bitplanet.net> <20040301201152.GD1078@phunnypharm.org>	 <40439D45.1040900@bitplanet.net> <20040301202646.GG1078@phunnypharm.org>	 <404A1C27.6060401@bitplanet.net>	 <1078633886.2625.62.camel@kino.dennedy.org>	 <404B1458.8070807@bitplanet.net>	 <1078674859.26273.11.camel@kino.dennedy.org>	 <404CFC88.5090503@bitplanet.net> <1078841832.26270.149.camel@kino.dennedy.org>
In-Reply-To: <1078841832.26270.149.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  9 15:08:12 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> An initial version of libiec61883 is now in subversion. The header
> iec61883.h roughly describes the interface objectives if not fully
> implemented. For DV, I plan an additional interface called the
> iec61883_dv_fb_ which will collect DIF blocks and position them to
> provide a frame-oriented API.

I had a quick look, and I think it looks great.  The iec61883 prefix 
works out alright I think, and the packetizer rename is good.  I never 
was crazy about the packetizer name anyway, I just took it from the 
standard.

Shouldn't the plug register structs be prefixed with iec61883_ also?

By the way, is there a tool to generate autogen.sh files did you use a 
newer template?  I just copied the one from libraw1394.

Kristian



