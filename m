From: Ben Collins <bcollins@debian.org>
Subject: Re: Problem to mount a DVD-Rom
Message-ID: <20030420151328.GP2528@phunnypharm.org>
References: <3EA008CE.1F3D391F@st.com> <20030418144305.GM2528@phunnypharm.org> <1050851943.24706.30.camel@localhost>
Mime-Version: 1.0
In-Reply-To: <1050851943.24706.30.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 20 08:26:10 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: David Baranes <david.baranes@st.com>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Sun, Apr 20, 2003 at 11:19:03AM -0400, Dan Dennedy wrote:
> I just want to second this verification that it works rather well for me
> too. For the past months, I have been working with a Pioneer DVD-RW, HP
> DVD+RW, a Powerfile 200 DVD-ROM jukebox, and a HDD, all firewire sbp2
> devices, often connected simultaneously across 2 OHCI adapters often
> with video cameras and converters being plugged in and used as well.
> 
> BTW, for burning I recommend dvd+rw-tools
> http://fy.chalmers.se/~appro/linux/DVD+RW/
> because it transparantly works with both DVD + and - drives and nicely
> integrates with mkisofs for DVD data or Video discs. Cdrecord-ProDVD
> works rather well, but the Free cdrecord requires an unsupported patch
> or the controversial dvdrecord fork--all of which do not work with plus
> drives. However, I still have to use cdrecord to burn CD data discs in a
> DVD burner. Also, I prefer cdrdao for burning CD Audio discs. So, there
> is not a simple elegant solution yet for DVD burners IMHO.

dvdrecord doesn't work with dvd+rw, but it does work with dvd+r. DVD+RW
tools doesn't work on sparc64 for me.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



