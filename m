Message-ID: <47BC48A1.2010105@control.lth.se>
Date: Wed, 20 Feb 2008 16:34:57 +0100
From: Anders Blomdell <anders.blomdell@control.lth.se>
MIME-Version: 1.0
Subject: Re: Image interleave with juju stack and 2 cameras
References: <47BB0F99.3080101@control.lth.se>
	<1203446333.28871.8.camel@aries.csail.mit.edu>
In-Reply-To: <1203446333.28871.8.camel@aries.csail.mit.edu>
Content-Type: multipart/mixed; boundary="------------040001030206020801030109"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------040001030206020801030109
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

David Moore wrote:
> On Tue, 2008-02-19 at 18:19 +0100, Anders Blomdell wrote:
>> Resend of (almost identical) message sent to linux1394-user, please bear with me.
>>
>> Anders Blomdell wrote:
>>> When using the juju stack, linux-2.6.25-rc2 libdc1394-2.0.1, libraw1394-1.3.0
>>> and 2 identical basler cameras, a program that essentially runs the loop below
>>> (error handling and initializations omitted for clarity), data from the two
>>> cameras gets mixed in the returned images, when running the old firewire stack
>>> (same versions of libdc and libraw, but not configured --with-juju-dir), images
>>> from the two cameras are separated. Does anybody have an idea of where to start
>>> to fix this problem?
> 
> The main problem is that juju currently only supports a single iso
> stream at a time.  I think the way it's implemented now, if you request
> a second stream, it just hands you back the context for the first
> stream.  I'm actually surprised it didn't cause your application to
> crash when doing this.
> 
> The second problem is that iso channel allocation in libdc1394 for juju
> is not implemented (all cameras currently get channel 0).  You can solve
> this manually, by specifying channel 0 for your first camera and channel
> 1 for the second camera using dc1394_video_set_iso_channel().  But that
> still won't solve the first problem.
As far as I can understand, what is needed is to somehow set
_platform_camera_t.iso_channel (dc1394/juju/juju.h) to different values for
different cameras, dc1394_video_set_iso_channel() is defined in
./dc1394/control.c and seems only to be concerned with setting camera registers.
The attached patch together with a call to
dc1394_iso_allocate_channel(camera, 1<<iso_channel, &dummy) in my program makes
both cameras capture data, but in the dc1394/linux/capture.c a call to
dc1394_video_set_iso_channel is done in platform_capture_setup, should this be
done in dc1394/juju/capture.c as well (and if so, how do we separate which iso
channel that is used for which camera)?

> 
> The short answer is that if you want to use multiple cameras at once,
> you should use the old stack.
> 
> If you want to help add the feature, take a look at line 681 of
> drivers/firewire/fw-cdev.h in the function ioctl_create_iso_context().
> I think it's just some book keeping that needs to be added.  The low
> level OHCI support already can handle multiple streams.
To summarize:

* I have got two cameras working without changes to the juju firewire stack, it
seems like the only thing needed to get this to work, is to pass different
request->channel values to ioctl_create_iso_context
* I'm still at loss of where juju._platform_camera_t.iso_channel should be
assigned (and what bookkeeping needs to be done between different
programs/different firewire cards).

Further advice is badly needed!

Regards

Anders Blomdell


-- 
Anders Blomdell                  Email: anders.blomdell@control.lth.se
Department of Automatic Control
Lund University                  Phone:    +46 46 222 4625
P.O. Box 118                     Fax:      +46 46 138118
SE-221 00 Lund, Sweden

--------------040001030206020801030109
Content-Type: text/plain; x-mac-type="0"; x-mac-creator="0";
	name="iso_alloc.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="iso_alloc.patch"

diff -urb libdc1394-2.0.1-orig/dc1394/juju/capture.c libdc1394-2.0.1/dc1394/juju/capture.c
--- libdc1394-2.0.1-orig/dc1394/juju/capture.c	2008-01-15 04:18:39.000000000 +0100
+++ libdc1394-2.0.1/dc1394/juju/capture.c	2008-02-20 14:40:30.000000000 +0100
@@ -135,9 +135,7 @@
 
     // allocate channel/bandwidth if requested
     if (flags & DC1394_CAPTURE_FLAGS_CHANNEL_ALLOC) {
-        dc1394_log_warning ("Warning: iso allocation not implemented yet for "
-                "juju drivers, using channel 0...");
-        if (dc1394_video_set_iso_channel (camera, 0) != DC1394_SUCCESS)
+        if (dc1394_video_set_iso_channel (camera, craw->iso_channel) != DC1394_SUCCESS)
             return DC1394_NO_ISO_CHANNEL;
     }
 
diff -urb libdc1394-2.0.1-orig/dc1394/juju/control.c libdc1394-2.0.1/dc1394/juju/control.c
--- libdc1394-2.0.1-orig/dc1394/juju/control.c	2008-01-15 04:18:39.000000000 +0100
+++ libdc1394-2.0.1/dc1394/juju/control.c	2008-02-20 15:10:17.000000000 +0100
@@ -337,7 +337,21 @@
 dc1394error_t
 platform_iso_allocate_channel (platform_camera_t * cam, uint64_t channels_allowed, int * channel)
 {
-    return DC1394_FUNCTION_NOT_SUPPORTED;
+  int i;
+
+  for (i = 0; i < 64; i++) {
+    if (((channels_allowed >> i) & 1)) {
+      cam->iso_channel = i;
+      if (channel) { *channel = i; }
+      break;
+    }
+  }
+  if (i == 64) {
+    dc1394_log_error ("Error: Failed to allocate iso channel");
+    return DC1394_NO_ISO_CHANNEL;
+  }
+
+  return DC1394_SUCCESS;
 }
 
 dc1394error_t

--------------040001030206020801030109--



