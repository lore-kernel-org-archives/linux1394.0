Subject: Re: [PATCH] ieee1394-core.h: make ack_code and tcode explicitly
	signed
From: Benjamin Herrenschmidt <benh@kernel.crashing.org>
In-Reply-To: <200507032147.j63LlbvK017181@einhorn.in-berlin.de>
References: <200507032147.j63LlbvK017181@einhorn.in-berlin.de>
Message-Id: <1120430322.31924.140.camel@gaston>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul  3 15:48:15 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sun, 2005-07-03 at 23:47 +0200, Stefan Richter wrote:
> Platforms differ WRT hpsb_packet.ack_code and hpsb_packet.tcode being
> signed char or unsigned char.
> 
> This leads to different behaviour when ack_code is cast to int in
> hpsb_packet_success(). All ACKX_* codes may be mistaken for invalid ack,
> although this only adds a spurious warning.
> 
> There does not seem to be a problem with tcode, but better be safe and
> use the same datatype on all platforms.
> 
> Spotted by Paul Mackerras (?) and Benjamin Herrenschmidt,
> http://marc.theaimsgroup.com/?l=linux1394-devel&m=111465364509329
> ACKX_* mismatch seen in a report by Sjoerd Simons,
> http://marc.theaimsgroup.com/?l=linux1394-user&m=111692728832395
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Ah yes, please fwd to Linus. (you got Paul's name spelling right btw :)

Ben.





