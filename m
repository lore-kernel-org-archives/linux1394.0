Subject: Re: libdc1394 file names
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030806105819.GA12934@localhost>
References: <20030805073149.GA7775@localhost>
	 <1060103154.30164.151.camel@dan>  <20030806105819.GA12934@localhost>
Message-Id: <1060180873.16244.302.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug  6 07:43:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: linux1394 devel <linux1394-devel@lists.sourceforge.net>, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

On Wed, 2003-08-06 at 06:58, Arne Caspari wrote:
> Reply to the mail from Dan Dennedy (dan@dennedy.org):
> 
> > The two are really unrelated. The so version changes based upon API/ABI
> > changes and levels of backwards compatibility (see libtool docs). The
> > package version changes based upon project management: milestones,
> > impact of revisions, etc.
> > 
> So it is the revision number that should have been changed. I changed it in 
> my code and the installation created libraries with the expected filenames. 
> 

You are correct; revision should have changed at the very least.
However, I think the interface did change with perhaps backwards
compatibility with 0.9.0. I am not sure since I was not really involved
in much of the changes for that release. However, now its difficult to
determine since the 0.9.1 release was not tagged in CVS [sigh]. We will
try to be more diligent in future releases. thank you.





