Date: Tue, 29 Jan 2013 23:29:47 -0500
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH 10/11] staging/fwserial: Fix premature unthrottle
Message-ID: <20130130042947.GA25371@kroah.com>
References: <1359430485-5301-1-git-send-email-peter@hurleysoftware.com>
	<1359430485-5301-10-git-send-email-peter@hurleysoftware.com>
MIME-Version: 1.0
In-Reply-To: <1359430485-5301-10-git-send-email-peter@hurleysoftware.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux-kernel@vger.kernel.org

On Mon, Jan 28, 2013 at 10:34:44PM -0500, Peter Hurley wrote:
> The unthrottle may restart the writer before the rx push
> has a chance to start emptying the rx buffer, resulting in an
> overflowed rx buffer and lost data.
> 
> Perform the actual device unthrottle with the rx push instead.
> 
> Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
> ---
>  drivers/staging/fwserial/fwserial.c | 30 ++++++++++++++----------------
>  1 file changed, 14 insertions(+), 16 deletions(-)

this patch fails to apply to my tree, but the 9 previous ones were fine,
so I'll not apply it, or ght 11/11 patch.  Care to fix it up and resend
both of them?

thanks,

greg k-h



