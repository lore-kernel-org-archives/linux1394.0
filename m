Message-ID: <19827.64.6.108.100.1098133031.squirrel@www.dennedy.org>
Subject: Re: raw1394_set_iso_handler() and non-static member vars
From: <dan@dennedy.org>
In-Reply-To: <cl0rip$3ao$1@sea.gmane.org>
References: <cl0rip$3ao$1@sea.gmane.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 18 13:58:03 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: m.evans@rdg.ac.uk
Cc: linux1394-devel@lists.sourceforge.net

> raw1394_set_iso_handler() takes a static function as the
> callback, right?

yes

> This means that the method I use in my
> class must be static, hence member vars must be static.

no

> Is there a better way of doing things that gets around
> all this?

yes, store a pointer to your object in the raw1394 handle using
raw1394_set_userdata(), in the callback function, get the opaque pointer
using raw1394_get_userdata(), and cast it to your object pointer. Then,
use the pointer to call a public method where you can access your members.
Kino does this; search for raw1394Reader::HandlerProxy():http://cvs.sf.net/viewcvs.py/kino/kino/src/ieee1394io.cc?view=auto

> the docs say iso handlers are deprecated in the
> 'new iso API'. does this new API solve the problem?

The new API also uses callbacks just not the same ones. libiec61883 in
subversion provides a simple, high-level DV API over this new API.
> what version of the kernel is it valid from?

2.4.22, IIRC.

There is a callback-less API in the form of dv1394.
+-DRD-+






