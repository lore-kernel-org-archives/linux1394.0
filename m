From: Erik Andersen <andersen@codepoet.org>
Subject: Re: ViewCVS re-enabled, problem found
Message-ID: <20040227230856.GA1914@codepoet.org>
Reply-To: andersen@codepoet.org
References: <20040227171415.GS4019@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20040227171415.GS4019@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 27 15:20:03 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On Fri Feb 27, 2004 at 12:14:15PM -0500, Ben Collins wrote:
> The issue with viewcvs was that I had enscript markup enabled, but
> didn't have the enscript binary installed. When execution of enscript
> failed, viewcvs didn't cleanup after itself and left the repo in a
> broken state.
> 
> I've installed enscript now, and things seem stable.

Great!

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



