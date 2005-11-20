From: Jason Jesso <jesso1607@rogers.com>
Subject: Re: libiec61883-1.0.0 compile problem
References: <200511181107.54100.jesso1607@rogers.com> <200511191921.36334.dan@dennedy.org>
In-Reply-To: <200511191921.36334.dan@dennedy.org>
MIME-Version: 1.0
Message-Id: <200511200848.27011.jesso1607@rogers.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 20 05:49:04 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, linux1394-devel@lists.sourceforge.net

You're right.  Works now.

Thanks

On November 19, 2005 10:21 pm, you wrote:
> On Friday 18 November 2005 08:07 am, Jason Jesso wrote:
> > I have libraw1394-1.2.0 installed (no problem).  I try to build
> > libiec61883-1.0.0 and get
> >
> >
> > cmp.c: In function `allocate_channel':
> > cmp.c:429: error: `RAW1394_MODIFY_ALLOC' undeclared (first use in this
> > function)
>
> More than likely you have more than one libraw1394 installation and the
> libiec61883 build is locating the older version of libraw1394's include
> files. Do an exhaustive search on your system for all raw1394.h files.



