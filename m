Message-ID: <488DFA0C.5010306@s5r6.in-berlin.de>
Date: Mon, 28 Jul 2008 18:55:40 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire:queue the right number of data
References: <416453059.30160@ustc.edu.cn>
	<48834500.2050507@s5r6.in-berlin.de>	<1217228630.13961.25.camel@pisces.mit.edu>	<488DA7DD.7050309@s5r6.in-berlin.de>	<488DA97D.6020603@s5r6.in-berlin.de>
	<1217259330.13961.30.camel@pisces.mit.edu>
In-Reply-To: <1217259330.13961.30.camel@pisces.mit.edu>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>, linux 1394 development list <linux1394-devel@lists.sourceforge.net>, JiSheng Zhang <jszhang3@mail.ustc.edu.cn>, Mikael Pettersson <mikpe@it.uu.se>

David Moore wrote:
> it would be safe for us to continue the duplication in the case
> of quadlet-sized reads.  That would allow apps that depended on the bug
> (like libdc1394) to keep working in the case of quadlet reads.

Sounds good so far.
-- 
Stefan Richter
-=====-==--- -=== ===--
http://arcgraph.de/sr/



