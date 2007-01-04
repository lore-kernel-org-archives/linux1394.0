Message-ID: <59ad55d30701041552j3594516do7fcccba291c84f63@mail.gmail.com>
Date: Thu, 4 Jan 2007 18:52:52 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH 2/3 update3] firewire: typo in Kconfig
In-Reply-To: <tkrat.a2731646b0db0b4a@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.1d394ddee492d535@s5r6.in-berlin.de>
	<tkrat.8152958199151299@s5r6.in-berlin.de>
	<tkrat.29bc7041e05c4df1@s5r6.in-berlin.de>
	<tkrat.ad6b891ae27fcfc7@s5r6.in-berlin.de>
	<tkrat.a2731646b0db0b4a@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 1/4/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Correct a typo.  Also spell FireWire consistently.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
>
> Update 2:  Yet another firewire -> FireWire.  %-|
> Update 3:  an -> a
>
>  drivers/firewire/Kconfig |   12 ++++++------
>  1 files changed, 6 insertions(+), 6 deletions(-)
>
>
> Kristian, are you continuing development based on sources that can be
> compiled outside a linux source tree?  If so, patches to Kconfig will
> obviously only be relevant to our -mm feed.

Yes, I'm primarily working in my out-of-kernel git tree, but I'll be
sending patches against the in-tree drivers to this list.  I just
pushed full bus management to my freedesktop repo, and will send it
shortly.  I want to test it a bit more, specifically that it works OK
in a network of multiple JUJU stacks.

Kristian



