From: Ben Collins <bcollins@debian.org>
Subject: Re: Patch for setting root reliably
Message-ID: <20021021182807.GI536@phunnypharm.org>
References: <20021021173157.GE536@phunnypharm.org> <000101c2792a$3a0022f0$2b416b82@ai.sri.com>
Mime-Version: 1.0
In-Reply-To: <000101c2792a$3a0022f0$2b416b82@ai.sri.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 11:29:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kurt Konolige <konolige@AI.SRI.COM>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Oct 21, 2002 at 10:49:38AM -0700, Kurt Konolige wrote:
> Folks, several months back I went to considerable trouble to track down and
> fix the problem with setting root, when multiple devices were on the bus.
> This fix works when there is a single cycle-master capable node, which is a
> fairly usual case.  I've attached the patch (again) to this message; it
> patches the current distribution.
> 
> Could you kindly add this patch to the distribution, and tell me when that
> occurs?  These patches are important to those of us who run video devices,
> and I seem to have trouble getting the keepers of the repository to include
> them, even after they've been checked out, like this one.

I'm pretty sure I told you before that you need to keep the indentation
of your patches the same as what we already use. While we do have a mix
(not my choice) of spaces vs. tabs. We do have a simple outline:

tabs for indents. tabs == 8 spaces (but I like to retain tabs)

for C ops like if/while/for, the first brace appears on the same line as
the op. Also, else should appear on the same line as the surrounding
close/open brace.

Regardless of how much technical effort you put into a patch, I can't
accept it if it blatantly ignores the surrounding indentation rules.
Making code hard to read doesn't help anymore.

So fix that, and resend the patch, please.

> +  /* check if host is IRM and not ROOT */
> +  if (host->is_irm && !host->is_root)
> +    {
> +      HPSB_NOTICE("Host IRM is not root, resetting");
> +      if (host->reset_retries++ < 4) 
> +	{
> +	  /* selfid stage did not yield valid cycle master */
> +	  hpsb_reset_bus(host, LONG_RESET_ROOT);
> +	} 
> +      else 
> +	{
> +	  host->reset_retries = 0;
> +	  HPSB_NOTICE("Stopping out-of-control reset loop");
> +	  HPSB_NOTICE("Warning - Cycle Master not set correctly");
> +	}
> +      return;
> +    }
> +
> +  host->reset_retries = 0;
> +  HPSB_INFO("Valid cycle master found");
> +}

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



