From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: libdc1394 file names
Message-ID: <20030806105819.GA12934@localhost>
References: <20030805073149.GA7775@localhost> <1060103154.30164.151.camel@dan>
Mime-Version: 1.0
In-Reply-To: <1060103154.30164.151.camel@dan>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug  6 03:59:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Reply to the mail from Dan Dennedy (dan@dennedy.org):

> The two are really unrelated. The so version changes based upon API/ABI
> changes and levels of backwards compatibility (see libtool docs). The
> package version changes based upon project management: milestones,
> impact of revisions, etc.
> 

I looked at the libtool doc and it says: 

---
REVISION
  The implementation number of the CURRENT interface.
---


So it is the revision number that should have been changed. I changed it in 
my code and the installation created libraries with the expected filenames. 




> > How do I tell which version is actually installed?
> 
> by distro package management facilities, or if you are compiling your
> own tarball and have lost track yourself; then reinstall.
> If you need to test version for application functionality, then test for
> the specific feature. I suppose we could a version definition to the
> installed header as well.

Thank god this is obviously not the way versioning works with linux libs. 
Imagine I have to talk to a customer who encounters problems which seem to 
come from an old version of the library: 

 Me: "What version of the library are you using?"
 Customer: "I dont know!"
 Me: "Ok, then I have to know the distribuition you are using to know which packed manager is to 
      be asked for the version. But promise me you have not installed the lib from a tarball without 
      prior deinstallation of the packet!"
 Customer: "I dont know the distribution, it was installed by the admin!"
 Me: "Ok, where is the admin?"
 Customer: "Never mind, I will switch back to Windows! This is to complicated to me!"



 ( This almost happened when I tried to figure out the version of libdc1394 with a customer on the phone ). 


  -Arne





> 
> 



