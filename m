From: Ben Collins <bcollins@debian.org>
Subject: Re: delurking with questions
Message-ID: <20021022014317.GH536@phunnypharm.org>
References: <3DB476D8.7080509@keyww.com> <20021021205016.B6748@morpheus>
Mime-Version: 1.0
In-Reply-To: <20021021205016.B6748@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 18:44:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Travis Griggs <tgriggs@keyww.com>, Linux1394 <linux1394-devel@lists.sourceforge.net>

On Mon, Oct 21, 2002 at 08:50:16PM -0400, Dan Maas wrote:
> * Travis Griggs (tgriggs@keyww.com) wrote:
> > * Where can I go to get a short list of the iso api and how to use it?
> > 
> > * Formerly, I had written my little send/recieve programs based on one 
> > of the test-libraw boilerplate programs? Are there newer/better examples 
> > of just iso setup, send, recieve.
> 
> The existing raw1394 ISO api does not work very well. I recommend you
> test the new/improved rawiso branch I am working on. You'll need to
> install an SVN client to get the code from SVN (see
> linux1394.org). The rawiso branch includes a patch to libraw1394 that
> adds the new ISO api to raw1394.h. (if you are interested in testing
> this, let me know - I will promise to write more thorough
> documentation and provide example code).

Actually, if you go to the viewcvs URL, to the branches/rawiso/
directory, you can then hit the "Download tarball" link at the bottom.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



