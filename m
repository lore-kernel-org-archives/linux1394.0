Date: Sat, 7 Feb 2015 17:10:55 +0800
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH] staging/fwserial: use correct vendor/version IDs
Message-ID: <20150207091055.GA907@kroah.com>
References: <54C940E0.5090906@ladisch.de>
 <54C9418F.1050600@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <54C9418F.1050600@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: devel@driverdev.osuosl.org, linux1394-devel@lists.sourceforge.net, Peter Hurley <peter@hurleysoftware.com>, linux-kernel@vger.kernel.org

On Wed, Jan 28, 2015 at 09:07:43PM +0100, Clemens Ladisch wrote:
> The driver was using the vendor ID 0xd00d1e from the FireWire core.
> However, this ID was not registered, and invalid.
> 
> Instead, use the vendor/version IDs that now are officially assigned to
> firewire-serial:
> https://ieee1394.wiki.kernel.org/index.php/IEEE_OUI_Assignments
> 
> Signed-off-by: Clemens Ladisch <clemens@ladisch.de>
> ---
>  drivers/staging/fwserial/TODO       |    5 ++---
>  drivers/staging/fwserial/fwserial.c |    4 ++--
>  2 files changed, 4 insertions(+), 5 deletions(-)

I'm dropping this from my queue until you all agree that I can apply it.

thanks,

greg k-h



