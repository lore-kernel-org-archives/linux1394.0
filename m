From: murray evans <m.evans@rdg.ac.uk>
Subject: raw1394_set_iso_handler() and non-static member vars
Message-ID: <cl0rip$3ao$1@sea.gmane.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 18 09:39:12 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

raw1394_set_iso_handler() takes a static function as the 
callback, right? This means that the method I use in my
class must be static, hence member vars must be static.
This is annoying as I need to receive two streams, from
two different firewire interface cards.



e.g.

(class is an abstraction of a camera, hence...)
static int Ccamera::FrameIsoHandler(..)
      but as this is using variables from the camera object,
      those variables need to be static, for this to work.
      but if they're static, then another instance of the
      class uses the same vars, and ends up using the same
      handle to the camera, instead of another camera.

Meaning I have to either re-write everything that worked
for one stream, or find some clever way of telling the
instances of my receiver classes to use a different set
of static members. Awkward and annoying.

Is there a better way of doing things that gets around
all this? the docs say iso handlers are deprecated in the
'new iso API'. does this new API solve the problem? what
version of the kernel is it valid from?




