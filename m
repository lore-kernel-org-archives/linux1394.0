From: Ben Collins <bcollins@debian.org>
Subject: Re: sbp2/1394 problem on AXP (Alpha)
Message-ID: <20040317155419.GT2255@phunnypharm.org>
References: <Pine.GSO.4.05.10403162347590.10056-100000@emdub.pubnix.org>
Mime-Version: 1.0
In-Reply-To: <Pine.GSO.4.05.10403162347590.10056-100000@emdub.pubnix.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Mar 17 09:16:21 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: syzygy@pubnix.org
Cc: linux1394-devel@lists.sourceforge.net

> I am suspecting that something is a miss in a variable size or byte
> order...  but not knowing the code, nor really having experiance with
> cross platform driver issues, I would be starting from scratch.
> Hints tips, pointers...  or is my machine just deciding to go psycho.
> 
> If this has been answered I appoligize.  Searching for hits with the word
> "alpha" in it really don't work that well.
 

Well, I doubt it's a cross platform issue. I know that the linux1394
stuff works on sparc64 (64-bit and big-endian), ppc (32-bit and
big-endian), and x86_64 (64-bit and little-endian).

I'm not sure what it would be.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



