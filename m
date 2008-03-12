From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] ieee1394: sbp2: fix for SYM13FW500 bridge (Datafab disk)
Date: Wed, 12 Mar 2008 10:06:20 -0400
References: <tkrat.cd36eb4efecd7f14@s5r6.in-berlin.de>
	<tkrat.6437b6cf5ad12894@s5r6.in-berlin.de>
In-Reply-To: <tkrat.6437b6cf5ad12894@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200803121006.20249.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux-kernel@vger.kernel.org

On Tuesday 11 March 2008 05:32:52 pm Stefan Richter wrote:
> Fix I/O errors due to SYM13FW500's inability to handle larger request
> sizes.  Reported by Piergiorgio Sartor <piergiorgio.sartor@nexgo.de> for
> firewire-sbp2 in https://bugzilla.redhat.com/show_bug.cgi?id=436879
>
> This fix is necessary because sbp2's default request size limit has been
> lifted since 2.6.25-rc1.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Signed-off-by: Jarod Wilson <jwilson@redhat.com>

-- 
Jarod Wilson
jwilson@redhat.com



