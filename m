From: Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH update] firewire: nosy: char device is not seekable
Date: Sat, 23 Oct 2010 10:57:17 +0200
References: <tkrat.42de7ec9907e63aa@s5r6.in-berlin.de>
	<201010131554.43089.arnd@arndb.de>
	<tkrat.f853df65a5128ca0@s5r6.in-berlin.de>
In-Reply-To: <tkrat.f853df65a5128ca0@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <201010231057.18135.arnd@arndb.de>
Content-Type: Text/Plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Saturday 23 October 2010, Stefan Richter wrote:
> Remove unnecessary .llseek handler that came in via an automated mass conversion.
> .llseek = NULL means no_llseek since commit 776c163b1b93.
> 
> The only client that uses this interface is nosy-dump in linux/tools/firewire
> and it knows not to seek in this char dev.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> I left out the addition of return nonseekable_open(...) in nosy_open in
> this update.  This works for nosy, but is it also formally correct?
> 

Most likely you also want the nonseekeable_open, which would prevent
both llseek and pread/pwrite, whereas leaving out llseek currently
only prevents llseek.

	Arnd




