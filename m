Message-ID: <48571A61.2060108@redhat.com>
Date: Mon, 16 Jun 2008 21:58:57 -0400
From: Jarod Wilson <jwilson@redhat.com>
MIME-Version: 1.0
Subject: Re: first shot at unified libraw1394
References: <27dd34e60804232356v34f6f708g93b3a959b43be245@mail.gmail.com>	<200804290056.03952.jwilson@redhat.com>
	<200804292120.02173.jwilson@redhat.com>
In-Reply-To: <200804292120.02173.jwilson@redhat.com>
Content-Type: multipart/mixed; boundary="------------000709070808050007040304"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>

This is a multi-part message in MIME format.
--------------000709070808050007040304
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Jarod Wilson wrote:
> On Tuesday 29 April 2008 12:56:03 am Jarod Wilson wrote:
>> On Thursday 24 April 2008 02:56:39 am Dan Dennedy wrote:
>>> I have worked on unifying libraw1394 across legacy ieee1394 and the
>>> new firewire (juju). It is mostly working in preliminary tests with
>>> testlibraw, dvcont, dvgrab, libiec61883's test-dv, and Kino. On juju,
>>> dvgrab and test-dv crash on exit
>> See Red Hat bugzilla #444354 and the patch attached to it. We're up against
>> a new Fedora release and I'm on the road at the moment, so I haven't yet
>> forwarded the patch along, but it does indeed fix the persistent segfault
>> on exit from dvgrab that we'd been seeing.
> [...]
> 
> Also, thanks much for doing this, it was on my "maybe after we get moved to 
> the new office" list, but I'm much happier to not have to do it. :)
> 
> I do intend to get a build into post-Fedora 9 rawhide using your git tree so 
> we can start getting wider testing that way. 

Bleah. I still need to get this taken care of in rawhide.

In related news... Someone opened a bugzilla involving kino crashes, which 
they say are traced to misc juju libraw1394 ioctls being fired off with 
partially uninitialized data. I haven't done much beyond glance at the patch, 
but figured it was worth bouncing up here ASAP.

https://bugzilla.redhat.com/show_bug.cgi?id=451727

Patch is attached to the bug and to this mail. Its against the Fedora 
libraw1394 1.3.0 + juju patches, not against Dan's unified git tree though. 
Yell at me, and I can probably spit out a git diff tomorrow...

-- 
Jarod Wilson
jwilson@redhat.com


--------------000709070808050007040304
Content-Type: text/plain;
 name="libraw1394-memset-and-patch-up-leaks.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
	filename="libraw1394-memset-and-patch-up-leaks.patch"

diff -ru libraw1394-1.3.0.orig/juju/raw1394-iso.c libraw1394-1.3.0/juju/raw1394-iso.c
--- libraw1394-1.3.0.orig/juju/raw1394-iso.c	2008-06-13 13:16:05.000000000 -0700
+++ libraw1394-1.3.0/juju/raw1394-iso.c	2008-06-13 12:59:11.000000000 -0700
@@ -395,6 +395,7 @@
 	}
 
 	handle->iso.closure.func = handle_iso_event;
+	memset(&ep, 0, sizeof(ep));
 	ep.events = EPOLLIN;
 	ep.data.ptr = &handle->iso.closure;
 	if (epoll_ctl(handle->epoll_fd, EPOLL_CTL_ADD,
@@ -405,6 +406,7 @@
 		return -1;
 	}
 
+	memset(&create, 0, sizeof(create));
 	create.type = type;
 	create.channel = channel;
 	create.speed = speed;
diff -ru libraw1394-1.3.0.orig/juju/raw1394.c libraw1394-1.3.0/juju/raw1394.c
--- libraw1394-1.3.0.orig/juju/raw1394.c	2008-06-13 13:16:05.000000000 -0700
+++ libraw1394-1.3.0/juju/raw1394.c	2008-06-13 12:41:55.000000000 -0700
@@ -154,6 +154,8 @@
 		fd = open(filename, O_RDWR);
 		if (fd < 0)
 			continue;
+		memset(&get_info, 0, sizeof(get_info));
+		memset(&reset, 0, sizeof(reset));
 		get_info.version = FW_CDEV_VERSION;
 		get_info.rom = 0;
 		get_info.rom_length = 0;
@@ -407,7 +409,10 @@
 	struct epoll_event ep;
 	int i;
 
+	memset(&ep, 0, sizeof(ep));
+
 	handle = malloc(sizeof *handle);
+	memset(handle, 0, sizeof(*handle));
 
 	handle->tag_handler = default_tag_handler;
 	handle->arm_tag_handler = default_arm_tag_handler;
@@ -593,6 +598,8 @@
 		if (fd < 0)
 			continue;
 
+		memset(&get_info, 0, sizeof(get_info));
+		memset(&reset, 0, sizeof(reset));
 		get_info.version = FW_CDEV_VERSION;
 		get_info.rom = 0;
 		get_info.rom_length = 0;
@@ -616,10 +623,12 @@
 			sizeof handle->devices[i].filename);
 
 		handle->devices[i].closure.func = handle_device_event;
+		memset(&ep, 0, sizeof(ep));
 		ep.events = EPOLLIN;
 		ep.data.ptr = &handle->devices[i].closure;
 		if (epoll_ctl(handle->epoll_fd, EPOLL_CTL_ADD, fd, &ep) < 0) {
 			close(fd);
+			closedir(dir);
 			return -1;
 		}
 
@@ -634,6 +643,7 @@
 		i++;
 	}
 
+	closedir(dir);
 	return 0;
 }
 
@@ -1286,6 +1296,7 @@
 
 	closure->callback = handle_fcp_request;
 
+	memset(&request, 0, sizeof(request));
 	request.offset = CSR_REGISTER_BASE + CSR_FCP_COMMAND;
 	request.length = CSR_FCP_END - CSR_FCP_COMMAND;
 	request.closure = ptr_to_u64(closure);
@@ -1328,6 +1339,7 @@
 	struct fw_cdev_get_info get_info;
 	int err;
 
+	memset(&get_info, 0, sizeof(get_info));
 	get_info.version = FW_CDEV_VERSION;
 	get_info.rom = ptr_to_u64(buffer);
 	get_info.rom_length = buffersize;
diff -ru libraw1394-1.3.0.orig/tools/testlibraw.c libraw1394-1.3.0/tools/testlibraw.c
--- libraw1394-1.3.0.orig/tools/testlibraw.c	2008-06-13 13:16:05.000000000 -0700
+++ libraw1394-1.3.0/tools/testlibraw.c	2008-06-13 12:24:54.000000000 -0700
@@ -202,6 +202,7 @@
 	read_topology_map(handle);
 
         printf("testing config rom stuff\n");
+	memset(rom, 0, sizeof(rom));
         retval=raw1394_get_config_rom(handle, rom, 0x100, &rom_size, &rom_version);
         printf("get_config_rom returned %d, romsize %d, rom_version %d\n",retval,rom_size,rom_version);
         printf("here are the first 10 quadlets:\n");

--------------000709070808050007040304--



