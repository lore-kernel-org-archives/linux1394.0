Message-ID: <4798B724.8050208@redhat.com>
Date: Thu, 24 Jan 2008 11:04:52 -0500
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: [PATCH 1/4] firewire: fw-sbp2: use device generation, not card
	generation
References: <tkrat.66a8b3070e07d80f@s5r6.in-berlin.de>
	<200711011453.35268.nickpiggin@59.167.57.211>
	<4729A1BF.8010800@s5r6.in-berlin.de>
	<tkrat.288da3bd61ecfb20@s5r6.in-berlin.de>
	<tkrat.a4385a83e8dc9e8d@s5r6.in-berlin.de>
In-Reply-To: <tkrat.a4385a83e8dc9e8d@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, Nick Piggin <nickpiggin@59.167.57.211>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Stefan Richter wrote:
> There was a small window where a login or reconnect job could use an
> already updated card generation with an outdated node ID.  We have to
> use the fw_device.generation here, not the fw_card.generation, because
> the generation must never be newer than the node ID when we emit a
> transaction.  This cannot be guaranteed with fw_card.generation.
> 
> Furthermore, the target's and initiator's node IDs can be obtained from
> fw_device and fw_card.  Dereferencing their underlying topology objects
> is not necessary.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Verified in concert with parts 2 and 3 as well as with 2, 3 and 4, to fix
'giving up on config rom' issues on multiple system and drive combinations
that were previously affected.

Signed-off-by: Jarod Wilson <jwilson@redhat.com>

-- 
Jarod Wilson
jwilson@redhat.com




