From: Ben Collins <bcollins@debian.org>
Subject: Re: selfid in bus reset behavior in ohci1394
Message-ID: <20021126024843.GI533@phunnypharm.org>
References: <1038277151.19637.192.camel@kino.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1038277151.19637.192.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 25 18:50:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

> 	SelfID received, but NodeID invalid

I think the general idea is that another reset should be coming down the
pipe. We changed this part of the code recently to prevent reset storms
from locking the machine up.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



