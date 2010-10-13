From: Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH] firewire: nosy: char device is not seekable
Date: Wed, 13 Oct 2010 15:54:42 +0200
References: <tkrat.42de7ec9907e63aa@s5r6.in-berlin.de>
In-Reply-To: <tkrat.42de7ec9907e63aa@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <201010131554.43089.arnd@arndb.de>
Content-Type: Text/Plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Wednesday 13 October 2010, Stefan Richter wrote:
> Amend .open handler accordingly and add .llseek = no_llseek handler.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> Arnd, is your mega-patch which adds legions of .llseek handlers done and
> to be merged soon as-is, or do you regenerate it regularly?  (linux-next
> commit 9711569d "llseek: automatically add .llseek fop")

I initially planned to regenerate it, but the flux is very small, so
I have decided to keep the version I have today and only do manual updates
to remove the conflicts and add the changes for new files that are missing
the .llseek pointers.

Your patch looks good, and I'll remove my change for this file accordingly.

Thanks!

	Arnd



