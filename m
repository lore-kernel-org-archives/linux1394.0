Message-ID: <46C6A213F79E1D4DA73AB018C2CF615813D268@deatcsstrmsx03.wins.fb.sony.de>
From: "Tiedemann, Stephen" <tiedemann@sony.de>
Subject: RE: libraw1394 release coming
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="----_=_NextPart_000_01C34F5E.FF7DA3D0"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 21 01:07:25 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Ben Collins' <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

This message is in MIME format. Since your mail reader does not understand
this format, some or all of this message may not be legible.

------_=_NextPart_000_01C34F5E.FF7DA3D0
Content-Type: text/plain;
	charset="ISO-8859-1"

Ben,

some time ago I submitted a patch to make a single 
libraw1394 handle usable by multiple threads, i.e.
thread safe. How about applying this to the upcoming
release. I've been using this patch quite a while now
in really heavy tests with other companies 1394 
implementations and it performs excellently (so at 
least it should not break anything).

- Stephen

> -----Original Message-----
> From: Tiedemann, Stephen [mailto:tiedemann@sony.de]
> Sent: Dienstag, 10. Juni 2003 14:47
> To: linux1394-devel@lists.sourceforge.net
> Subject: Using libraw1394 with multi-threaded app
> 
> 
> Hello,
> 
> I'm using libraw1394 with a heavily multi-threaded 
> application and found hints on this reflector that
> libraw139 is not thread safe (i.e. it was suggested
> to use multiple raw1394 handles, one per thread).
> In the source code I found that calls into the 
> driver make use of a raw1394_request struct that is
> allocated as part of the raw139 handle, thus clearly
> prohibiting calls from different threads. However,
> as the raw1394_request struct is used in the kernel 
> only during the call, local allocation in function
> scope eliminates the problem. A patch for this is
> attached.
> 
> -stephen
> 

> -----Original Message-----
> From: Ben Collins [mailto:bcollins@debian.org]
> Sent: Sonntag, 13. Juli 2003 00:54
> To: linux1394-devel@lists.sourceforge.net
> Subject: libraw1394 release coming
> 
> 
> Any last requests? I've been wanting to get the new ioctl/rawiso stuff
> out for awhile. The soversion is being bumped to 6.0.1.
> 
> -- 
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
> Deqo       - http://www.deqo.com/
> 
> 
> -------------------------------------------------------
> This SF.Net email sponsored by: Parasoft
> Error proof Web apps, automate testing & more.
> Download & eval WebKing and get a free book.
> www.parasoft.com/bulletproofapps1
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 


------_=_NextPart_000_01C34F5E.FF7DA3D0
Content-Type: application/octet-stream;
	name="libraw1394-patch-reentrancy.diff"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
	filename="libraw1394-patch-reentrancy.diff"

diff -r -u ./src/arm.c ../libraw1394-patch-reentrancy/src/arm.c=0A=
--- ./src/arm.c	2002-10-23 23:22:22.000000000 +0200=0A=
+++ ../libraw1394-patch-reentrancy/src/arm.c	2003-05-23 =
16:07:10.000000000 +0200=0A=
@@ -50,25 +50,25 @@=0A=
                          arm_options_t client_transactions)=0A=
 {=0A=
         int     retval=3D0;=0A=
-        struct  raw1394_request *req =3D &(handle->req);=0A=
+        struct  raw1394_request req;=0A=
 =0A=
 	if (((start & ~(0xFFFFFFFFFFFF)) !=3D 0) ||=0A=
                 (((start + length) & ~(0xFFFFFFFFFFFF)) !=3D 0)) {=0A=
                 errno =3D EINVAL;=0A=
                 return (-1);=0A=
 	}=0A=
-        CLEAR_REQ(req);=0A=
-        req->type =3D RAW1394_REQ_ARM_REGISTER;=0A=
-        req->generation =3D handle->generation; /* not necessary */=0A=
-        req->address =3D start;=0A=
-        req->length =3D length;=0A=
-        req->tag =3D arm_tag;=0A=
-        req->recvb =3D ptr2int(handle->buffer); /* arm_handle on =
success */ =0A=
-        req->misc =3D ((client_transactions & 0x0f) << =
8)|((notification_options & 0x0F) << 4)|(access_rights & 0x0F)=0A=
+        CLEAR_REQ(&req);=0A=
+        req.type =3D RAW1394_REQ_ARM_REGISTER;=0A=
+        req.generation =3D handle->generation; /* not necessary */=0A=
+        req.address =3D start;=0A=
+        req.length =3D length;=0A=
+        req.tag =3D arm_tag;=0A=
+        req.recvb =3D ptr2int(handle->buffer); /* arm_handle on =
success */ =0A=
+        req.misc =3D ((client_transactions & 0x0f) << =
8)|((notification_options & 0x0F) << 4)|(access_rights & 0x0F)=0A=
                     |((ARM_REC_LENGTH & 0xFFFF) << 16);=0A=
-        req->sendb =3D ptr2int(initial_value); =0A=
-        retval =3D (int) write(handle->fd, req, sizeof(*req));=0A=
-        return (retval =3D=3D sizeof(*req)) ? 0:-1;=0A=
+        req.sendb =3D ptr2int(initial_value); =0A=
+        retval =3D (int) write(handle->fd, &req, sizeof(req));=0A=
+        return (retval =3D=3D sizeof(req)) ? 0:-1;=0A=
 }=0A=
 =0A=
 /*=0A=
@@ -82,12 +82,12 @@=0A=
 int raw1394_arm_unregister (struct raw1394_handle *handle, nodeaddr_t =
start)=0A=
 {=0A=
         int retval;=0A=
-        struct raw1394_request *req =3D &(handle->req);=0A=
+        struct raw1394_request req;=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
-        req->type =3D RAW1394_REQ_ARM_UNREGISTER;=0A=
-        req->generation =3D handle->generation; /* not necessary */=0A=
-        req->address =3D start;=0A=
-        retval =3D write(handle->fd, req, sizeof(*req));=0A=
-        return (retval =3D=3D sizeof(*req)) ? 0:-1;=0A=
+        CLEAR_REQ(&req);=0A=
+        req.type =3D RAW1394_REQ_ARM_UNREGISTER;=0A=
+        req.generation =3D handle->generation; /* not necessary */=0A=
+        req.address =3D start;=0A=
+        retval =3D write(handle->fd, &req, sizeof(req));=0A=
+        return (retval =3D=3D sizeof(req)) ? 0:-1;=0A=
 }=0A=
diff -r -u ./src/eventloop.c =
../libraw1394-patch-reentrancy/src/eventloop.c=0A=
--- ./src/eventloop.c	2003-01-06 05:08:00.000000000 +0100=0A=
+++ ../libraw1394-patch-reentrancy/src/eventloop.c	2003-05-23 =
16:12:13.000000000 +0200=0A=
@@ -40,27 +40,27 @@=0A=
  **/=0A=
 int raw1394_loop_iterate(struct raw1394_handle *handle)=0A=
 {=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
         int retval =3D 0, channel;=0A=
 =0A=
-        if (read(handle->fd, req, sizeof(*req)) < 0) {=0A=
+        if (read(handle->fd, &req, sizeof(req)) < 0) {=0A=
                 return -1;=0A=
         }=0A=
 =0A=
-        switch (req->type) {=0A=
+        switch (req.type) {=0A=
         case RAW1394_REQ_BUS_RESET:=0A=
                 if (handle->protocol_version =3D=3D 3) {=0A=
-                        handle->num_of_nodes =3D req->misc & =
0xffff;=0A=
-                        handle->local_id =3D req->misc >> 16;=0A=
+                        handle->num_of_nodes =3D req.misc & 0xffff;=0A=
+                        handle->local_id =3D req.misc >> 16;=0A=
                 } else {=0A=
-                        handle->num_of_nodes =3D req->misc & 0xff;=0A=
-                        handle->irm_id =3D ((req->misc >> 8) & 0xff) | =
0xffc0;=0A=
-                        handle->local_id =3D req->misc >> 16;=0A=
+                        handle->num_of_nodes =3D req.misc & 0xff;=0A=
+                        handle->irm_id =3D ((req.misc >> 8) & 0xff) | =
0xffc0;=0A=
+                        handle->local_id =3D req.misc >> 16;=0A=
                 }=0A=
 =0A=
                 if (handle->bus_reset_handler) {=0A=
                         retval =3D =
handle->bus_reset_handler(handle,=0A=
-                                                           =
req->generation);=0A=
+                                                           =
req.generation);=0A=
                 }=0A=
                 break;=0A=
 =0A=
@@ -72,31 +72,31 @@=0A=
 =0A=
                 if (handle->iso_handler[channel]) {=0A=
                         retval =3D =
handle->iso_handler[channel](handle, channel,=0A=
-                                                              =
req->length,=0A=
+                                                              =
req.length,=0A=
                                                               =
handle->buffer);=0A=
                 }=0A=
                 break;=0A=
 =0A=
         case RAW1394_REQ_FCP_REQUEST:=0A=
                 if (handle->fcp_handler) {=0A=
-                        retval =3D handle->fcp_handler(handle, =
req->misc & 0xffff,=0A=
-                                                     req->misc >> =
16,=0A=
-                                                     req->length,=0A=
+                        retval =3D handle->fcp_handler(handle, =
req.misc & 0xffff,=0A=
+                                                     req.misc >> =
16,=0A=
+                                                     req.length,=0A=
                                                      (char =
*)handle->buffer);=0A=
                 }=0A=
                 break;=0A=
 =0A=
         case RAW1394_REQ_ARM:=0A=
                 if (handle->arm_tag_handler) {=0A=
-                        retval =3D handle->arm_tag_handler(handle, =
req->tag,=0A=
-                                 (req->misc & (0xFF)), =0A=
-                                 ((req->misc >> 16) & (0xFFFF)),=0A=
-                                 int2ptr(req->recvb));=0A=
+                        retval =3D handle->arm_tag_handler(handle, =
req.tag,=0A=
+                                 (req.misc & (0xFF)), =0A=
+                                 ((req.misc >> 16) & (0xFFFF)),=0A=
+                                 int2ptr(req.recvb));=0A=
                 } =0A=
                 break;=0A=
                 =0A=
         case RAW1394_REQ_ECHO:=0A=
-                retval=3Dreq->misc;=0A=
+                retval=3Dreq.misc;=0A=
                 break;=0A=
 =0A=
         case RAW1394_REQ_RAWISO_ACTIVITY:=0A=
@@ -105,8 +105,8 @@=0A=
         =0A=
         default:=0A=
                 if (handle->tag_handler) {=0A=
-                        retval =3D handle->tag_handler(handle, =
req->tag,=0A=
-                                                     req->error);=0A=
+                        retval =3D handle->tag_handler(handle, =
req.tag,=0A=
+                                                     req.error);=0A=
                 }=0A=
                 break;=0A=
         }=0A=
diff -r -u ./src/fcp.c ../libraw1394-patch-reentrancy/src/fcp.c=0A=
--- ./src/fcp.c	2002-10-14 00:54:49.000000000 +0200=0A=
+++ ../libraw1394-patch-reentrancy/src/fcp.c	2003-05-23 =
16:13:35.000000000 +0200=0A=
@@ -21,17 +21,17 @@=0A=
         struct sync_cb_data sd =3D { 0, 0 };=0A=
         struct raw1394_reqhandle rh =3D { =
(req_callback_t)_raw1394_sync_cb, &sd };=0A=
         int err;=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
-        req->type =3D RAW1394_REQ_FCP_LISTEN;=0A=
-        req->generation =3D handle->generation;=0A=
-        req->misc =3D startstop;=0A=
-        req->tag =3D ptr2int(&rh);=0A=
-        req->recvb =3D ptr2int(handle->buffer);=0A=
-        req->length =3D 512;=0A=
+        CLEAR_REQ(&req);=0A=
+        req.type =3D RAW1394_REQ_FCP_LISTEN;=0A=
+        req.generation =3D handle->generation;=0A=
+        req.misc =3D startstop;=0A=
+        req.tag =3D ptr2int(&rh);=0A=
+        req.recvb =3D ptr2int(handle->buffer);=0A=
+        req.length =3D 512;=0A=
 =0A=
-        err =3D write(handle->fd, req, sizeof(*req));=0A=
+        err =3D write(handle->fd, &req, sizeof(req));=0A=
         while (!sd.done) {=0A=
                 if (err < 0) return err;=0A=
                 err =3D raw1394_loop_iterate(handle);=0A=
diff -r -u ./src/iso.c ../libraw1394-patch-reentrancy/src/iso.c=0A=
--- ./src/iso.c	2003-02-22 05:31:28.000000000 +0100=0A=
+++ ../libraw1394-patch-reentrancy/src/iso.c	2003-05-23 =
16:15:10.000000000 +0200=0A=
@@ -28,17 +28,17 @@=0A=
         struct sync_cb_data sd =3D { 0, 0 };=0A=
         struct raw1394_reqhandle rh =3D { =
(req_callback_t)_raw1394_sync_cb, &sd };=0A=
         int err;=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
-        req->type =3D RAW1394_REQ_ISO_LISTEN;=0A=
-        req->generation =3D handle->generation;=0A=
-        req->misc =3D channel;=0A=
-        req->tag =3D ptr2int(&rh);=0A=
-        req->recvb =3D ptr2int(handle->buffer);=0A=
-        req->length =3D HBUF_SIZE;=0A=
+        CLEAR_REQ(&req);=0A=
+        req.type =3D RAW1394_REQ_ISO_LISTEN;=0A=
+        req.generation =3D handle->generation;=0A=
+        req.misc =3D channel;=0A=
+        req.tag =3D ptr2int(&rh);=0A=
+        req.recvb =3D ptr2int(handle->buffer);=0A=
+        req.length =3D HBUF_SIZE;=0A=
 =0A=
-        err =3D write(handle->fd, req, sizeof(*req));=0A=
+        err =3D write(handle->fd, &req, sizeof(req));=0A=
         while (!sd.done) {=0A=
                 if (err < 0) return err;=0A=
                 err =3D raw1394_loop_iterate(handle);=0A=
diff -r -u ./src/main.c ../libraw1394-patch-reentrancy/src/main.c=0A=
--- ./src/main.c	2003-04-08 00:23:20.000000000 +0200=0A=
+++ ../libraw1394-patch-reentrancy/src/main.c	2003-05-23 =
17:19:45.000000000 +0200=0A=
@@ -84,28 +84,28 @@=0A=
 =0A=
 static unsigned int init_rawdevice(struct raw1394_handle *h)=0A=
 {=0A=
-        struct raw1394_request *req =3D &h->req;=0A=
+        struct raw1394_request req;=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
-        req->type =3D RAW1394_REQ_INITIALIZE;=0A=
-        req->misc =3D RAW1394_KERNELAPI_VERSION;=0A=
+        CLEAR_REQ(&req);=0A=
+        req.type =3D RAW1394_REQ_INITIALIZE;=0A=
+        req.misc =3D RAW1394_KERNELAPI_VERSION;=0A=
         h->protocol_version =3D RAW1394_KERNELAPI_VERSION;=0A=
 =0A=
-        if (write(h->fd, req, sizeof(*req)) < 0) return -1;=0A=
-        if (read(h->fd, req, sizeof(*req)) < 0) return -1;=0A=
+        if (write(h->fd, &req, sizeof(req)) < 0) return -1;=0A=
+        if (read(h->fd, &req, sizeof(req)) < 0) return -1;=0A=
 =0A=
-        if (req->error =3D=3D RAW1394_ERROR_COMPAT && req->misc =3D=3D =
3) {=0A=
+        if (req.error =3D=3D RAW1394_ERROR_COMPAT && req.misc =3D=3D =
3) {=0A=
                 h->protocol_version =3D 3;=0A=
-                if (write(h->fd, req, sizeof(*req)) < 0) return -1;=0A=
-                if (read(h->fd, req, sizeof(*req)) < 0) return -1;=0A=
+                if (write(h->fd, &req, sizeof(req)) < 0) return -1;=0A=
+                if (read(h->fd, &req, sizeof(req)) < 0) return -1;=0A=
         }=0A=
 =0A=
-        if (req->error) {=0A=
+        if (req.error) {=0A=
                 errno =3D 0;=0A=
                 return -1;=0A=
         }=0A=
 =0A=
-        return req->generation;=0A=
+        return req.generation;=0A=
 }=0A=
 =0A=
 =0A=
@@ -308,36 +308,36 @@=0A=
                           struct raw1394_portinfo *pinf, int =
maxports)=0A=
 {=0A=
         int num;=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
         struct raw1394_khost_list *khl;=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
-        req->type =3D RAW1394_REQ_LIST_CARDS;=0A=
-        req->generation =3D handle->generation;=0A=
-        req->recvb =3D ptr2int(handle->buffer);=0A=
-        req->length =3D HBUF_SIZE;=0A=
+        CLEAR_REQ(&req);=0A=
+        req.type =3D RAW1394_REQ_LIST_CARDS;=0A=
+        req.generation =3D handle->generation;=0A=
+        req.recvb =3D ptr2int(pinf);=0A=
+        req.length =3D sizeof(struct raw1394_portinfo) * maxports;=0A=
 =0A=
         while (1) {=0A=
-                if (write(handle->fd, req, sizeof(*req)) < 0) return =
-1;=0A=
-                if (read(handle->fd, req, sizeof(*req)) < 0) return =
-1;=0A=
+                if (write(handle->fd, &req, sizeof(req)) < 0) return =
-1;=0A=
+                if (read(handle->fd, &req, sizeof(req)) < 0) return =
-1;=0A=
 =0A=
-                if (!req->error) break;=0A=
+                if (!req.error) break;=0A=
 =0A=
-                if (req->error =3D=3D RAW1394_ERROR_GENERATION) {=0A=
-                        handle->generation =3D req->generation;=0A=
+                if (req.error =3D=3D RAW1394_ERROR_GENERATION) {=0A=
+                        handle->generation =3D req.generation;=0A=
                         continue;=0A=
                 }=0A=
 =0A=
                 return -1;=0A=
         }=0A=
 =0A=
-        for (num =3D req->misc, khl =3D (struct raw1394_khost_list =
*)handle->buffer;=0A=
+        for (num =3D req.misc, khl =3D (struct raw1394_khost_list *) =
int2ptr(req.recvb);=0A=
              num && maxports; num--, maxports--, pinf++, khl++) {=0A=
                 pinf->nodes =3D khl->nodes;=0A=
                 strcpy(pinf->name, khl->name);=0A=
         }=0A=
 =0A=
-        return req->misc;=0A=
+        return req.misc;=0A=
 }=0A=
 =0A=
 =0A=
@@ -358,20 +358,20 @@=0A=
  **/=0A=
 int raw1394_set_port(struct raw1394_handle *handle, int port)=0A=
 {=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
+        CLEAR_REQ(&req);=0A=
 =0A=
-        req->type =3D RAW1394_REQ_SET_CARD;=0A=
-        req->generation =3D handle->generation;=0A=
-        req->misc =3D port;=0A=
+        req.type =3D RAW1394_REQ_SET_CARD;=0A=
+        req.generation =3D handle->generation;=0A=
+        req.misc =3D port;=0A=
 =0A=
-        if (write(handle->fd, req, sizeof(*req)) < 0) return -1;=0A=
-        if (read(handle->fd, req, sizeof(*req)) < 0) return -1;=0A=
+        if (write(handle->fd, &req, sizeof(req)) < 0) return -1;=0A=
+        if (read(handle->fd, &req, sizeof(req)) < 0) return -1;=0A=
 =0A=
-        switch (req->error) {=0A=
+        switch (req.error) {=0A=
         case RAW1394_ERROR_GENERATION:=0A=
-                handle->generation =3D req->generation;=0A=
+                handle->generation =3D req.generation;=0A=
                 errno =3D ESTALE;=0A=
                 return -1;=0A=
         case RAW1394_ERROR_INVALID_ARG:=0A=
@@ -379,14 +379,14 @@=0A=
                 return -1;=0A=
         case RAW1394_ERROR_NONE:=0A=
                 if (handle->protocol_version =3D=3D 3) {=0A=
-                        handle->num_of_nodes =3D req->misc & =
0xffff;=0A=
-                        handle->local_id =3D req->misc >> 16;=0A=
+                        handle->num_of_nodes =3D req.misc & 0xffff;=0A=
+                        handle->local_id =3D req.misc >> 16;=0A=
                 } else {=0A=
-                        handle->num_of_nodes =3D req->misc & 0xff;=0A=
-                        handle->irm_id =3D ((req->misc >> 8) & 0xff) | =
0xffc0;=0A=
-                        handle->local_id =3D req->misc >> 16;=0A=
+                        handle->num_of_nodes =3D req.misc & 0xff;=0A=
+                        handle->irm_id =3D ((req.misc >> 8) & 0xff) | =
0xffc0;=0A=
+                        handle->local_id =3D req.misc >> 16;=0A=
                 }=0A=
-                handle->generation =3D req->generation;=0A=
+                handle->generation =3D req.generation;=0A=
                 return 0;=0A=
         default:=0A=
                 errno =3D 0;=0A=
@@ -430,15 +430,15 @@=0A=
 =0A=
 int raw1394_reset_bus_new(struct raw1394_handle *handle, int type)=0A=
 {=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
+        CLEAR_REQ(&req);=0A=
 =0A=
-        req->type =3D RAW1394_REQ_RESET_BUS;=0A=
-        req->generation =3D handle->generation;=0A=
-        req->misc =3D type;=0A=
+        req.type =3D RAW1394_REQ_RESET_BUS;=0A=
+        req.generation =3D handle->generation;=0A=
+        req.misc =3D type;=0A=
 	=0A=
-        if (write(handle->fd, req, sizeof(*req)) < 0) return -1;=0A=
+        if (write(handle->fd, &req, sizeof(req)) < 0) return -1;=0A=
 =0A=
         return 0; /* success */=0A=
 }=0A=
@@ -461,15 +461,15 @@=0A=
 int raw1394_busreset_notify (struct raw1394_handle *handle, =0A=
                              int off_on_switch)=0A=
 {=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
+        CLEAR_REQ(&req);=0A=
 =0A=
-        req->type =3D RAW1394_REQ_RESET_NOTIFY;=0A=
-        req->generation =3D handle->generation;=0A=
-        req->misc =3D off_on_switch;=0A=
+        req.type =3D RAW1394_REQ_RESET_NOTIFY;=0A=
+        req.generation =3D handle->generation;=0A=
+        req.misc =3D off_on_switch;=0A=
 =0A=
-        if (write(handle->fd, req, sizeof(*req)) < 0) return -1;=0A=
+        if (write(handle->fd, &req, sizeof(req)) < 0) return -1;=0A=
 =0A=
         return 0; /* success */=0A=
 }=0A=
@@ -477,18 +477,18 @@=0A=
 int raw1394_update_config_rom(raw1394handle_t handle, const =
quadlet_t=0A=
         *new_rom, size_t size, unsigned char rom_version)=0A=
 {=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
         int status;=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
+        CLEAR_REQ(&req);=0A=
 =0A=
-        req->type =3D RAW1394_REQ_UPDATE_ROM;=0A=
-        req->sendb =3D (unsigned long) new_rom;=0A=
-        req->length =3D size;=0A=
-        req->misc =3D rom_version;=0A=
-        req->recvb =3D (unsigned long) &status;=0A=
+        req.type =3D RAW1394_REQ_UPDATE_ROM;=0A=
+        req.sendb =3D (unsigned long) new_rom;=0A=
+        req.length =3D size;=0A=
+        req.misc =3D rom_version;=0A=
+        req.recvb =3D (unsigned long) &status;=0A=
 =0A=
-        if (write(handle->fd, req, sizeof(*req)) < 0) return -8;=0A=
+        if (write(handle->fd, &req, sizeof(req)) < 0) return -8;=0A=
 =0A=
         return status;=0A=
 }=0A=
@@ -496,19 +496,19 @@=0A=
 int raw1394_get_config_rom(raw1394handle_t handle, quadlet_t =
*buffer,=0A=
         size_t buffersize, size_t *rom_size, unsigned char =
*rom_version)=0A=
 {=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
         int status;=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
+        CLEAR_REQ(&req);=0A=
 =0A=
-        req->type =3D RAW1394_REQ_GET_ROM;=0A=
-        req->recvb =3D (unsigned long) buffer;=0A=
-        req->length =3D buffersize;=0A=
-        req->tag =3D (unsigned long) rom_size;=0A=
-        req->address =3D (unsigned long) rom_version;=0A=
-        req->sendb =3D (unsigned long) &status;=0A=
+        req.type =3D RAW1394_REQ_GET_ROM;=0A=
+        req.recvb =3D (unsigned long) buffer;=0A=
+        req.length =3D buffersize;=0A=
+        req.tag =3D (unsigned long) rom_size;=0A=
+        req.address =3D (unsigned long) rom_version;=0A=
+        req.sendb =3D (unsigned long) &status;=0A=
 =0A=
-        if (write(handle->fd, req, sizeof(*req)) < 0) return -8;=0A=
+        if (write(handle->fd, &req, sizeof(req)) < 0) return -8;=0A=
 =0A=
         return status;=0A=
 }=0A=
diff -r -u ./src/raw1394_private.h =
../libraw1394-patch-reentrancy/src/raw1394_private.h=0A=
--- ./src/raw1394_private.h	2003-01-15 14:14:47.000000000 +0100=0A=
+++ ../libraw1394-patch-reentrancy/src/raw1394_private.h	2003-05-23 =
16:40:22.000000000 +0200=0A=
@@ -42,7 +42,6 @@=0A=
 	raw1394_iso_xmit_handler_t iso_xmit_handler;=0A=
 	raw1394_iso_recv_handler_t iso_recv_handler;=0A=
 =0A=
-        struct raw1394_request req;=0A=
         quadlet_t buffer[HBUF_SIZE/4]; /* 2048 */=0A=
 };=0A=
 =0A=
diff -r -u ./src/readwrite.c =
../libraw1394-patch-reentrancy/src/readwrite.c=0A=
--- ./src/readwrite.c	2003-01-05 21:58:19.000000000 +0100=0A=
+++ ../libraw1394-patch-reentrancy/src/readwrite.c	2003-05-23 =
16:46:33.000000000 +0200=0A=
@@ -54,19 +54,19 @@=0A=
                        nodeaddr_t addr, size_t length, quadlet_t =
*buffer,=0A=
                        unsigned long tag)=0A=
 {=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
+        CLEAR_REQ(&req);=0A=
 =0A=
-        req->type =3D RAW1394_REQ_ASYNC_READ;=0A=
-        req->generation =3D handle->generation;=0A=
-        req->tag =3D tag;=0A=
+        req.type =3D RAW1394_REQ_ASYNC_READ;=0A=
+        req.generation =3D handle->generation;=0A=
+        req.tag =3D tag;=0A=
 =0A=
-        req->address =3D ((__u64)node << 48) | addr;=0A=
-        req->length =3D length;=0A=
-        req->recvb =3D ptr2int(buffer);=0A=
+        req.address =3D ((__u64)node << 48) | addr;=0A=
+        req.length =3D length;=0A=
+        req.recvb =3D ptr2int(buffer);=0A=
 =0A=
-        return (int)write(handle->fd, req, sizeof(*req));=0A=
+        return (int)write(handle->fd, &req, sizeof(req));=0A=
 }=0A=
 =0A=
 =0A=
@@ -93,19 +93,19 @@=0A=
                         nodeaddr_t addr, size_t length, quadlet_t =
*data,=0A=
                         unsigned long tag)=0A=
 {=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
+        CLEAR_REQ(&req);=0A=
 =0A=
-        req->type =3D RAW1394_REQ_ASYNC_WRITE;=0A=
-        req->generation =3D handle->generation;=0A=
-        req->tag =3D tag;=0A=
+        req.type =3D RAW1394_REQ_ASYNC_WRITE;=0A=
+        req.generation =3D handle->generation;=0A=
+        req.tag =3D tag;=0A=
 =0A=
-        req->address =3D ((__u64)node << 48) | addr;=0A=
-        req->length =3D length;=0A=
-        req->sendb =3D ptr2int(data);=0A=
+        req.address =3D ((__u64)node << 48) | addr;=0A=
+        req.length =3D length;=0A=
+        req.sendb =3D ptr2int(data);=0A=
 =0A=
-        return (int)write(handle->fd, req, sizeof(*req));=0A=
+        return (int)write(handle->fd, &req, sizeof(req));=0A=
 }=0A=
 =0A=
 =0A=
@@ -133,7 +133,7 @@=0A=
                        nodeaddr_t addr, unsigned int extcode, =
quadlet_t data,=0A=
                        quadlet_t arg, quadlet_t *result, unsigned long =
tag)=0A=
 {=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
         quadlet_t sendbuf[2];=0A=
 =0A=
         if ((extcode > 7) || (extcode =3D=3D 0)) {=0A=
@@ -141,37 +141,37 @@=0A=
                 return -1;=0A=
         }=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
+        CLEAR_REQ(&req);=0A=
 =0A=
-        req->type =3D RAW1394_REQ_LOCK;=0A=
-        req->generation =3D handle->generation;=0A=
-        req->tag =3D tag;=0A=
-=0A=
-        req->address =3D ((__u64)node << 48) | addr;=0A=
-        req->sendb =3D ptr2int(sendbuf);=0A=
-        req->recvb =3D ptr2int(result);=0A=
-        req->misc =3D extcode;=0A=
+        req.type =3D RAW1394_REQ_LOCK;=0A=
+        req.generation =3D handle->generation;=0A=
+        req.tag =3D tag;=0A=
+=0A=
+        req.address =3D ((__u64)node << 48) | addr;=0A=
+        req.sendb =3D ptr2int(sendbuf);=0A=
+        req.recvb =3D ptr2int(result);=0A=
+        req.misc =3D extcode;=0A=
 =0A=
         switch (extcode) {=0A=
         case 3: /* EXTCODE_FETCH_ADD */=0A=
         case 4: /* EXTCODE_LITTLE_ADD */=0A=
                 sendbuf[0] =3D data;=0A=
-                req->length =3D 4;=0A=
+                req.length =3D 4;=0A=
                 break;=0A=
         default:=0A=
                 sendbuf[0] =3D arg;=0A=
                 sendbuf[1] =3D data;=0A=
-                req->length =3D 8;=0A=
+                req.length =3D 8;=0A=
                 break;=0A=
         }=0A=
-        return (int)write(handle->fd, req, sizeof(*req));=0A=
+        return (int)write(handle->fd, &req, sizeof(req));=0A=
 }=0A=
 =0A=
 int raw1394_start_lock64(struct raw1394_handle *handle, nodeid_t =
node,=0A=
                          nodeaddr_t addr, unsigned int extcode, =
octlet_t data,=0A=
                          octlet_t arg, octlet_t *result, unsigned long =
tag)=0A=
 {=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
         octlet_t sendbuf[2];=0A=
 =0A=
         if ((extcode > 7) || (extcode =3D=3D 0)) {=0A=
@@ -179,31 +179,31 @@=0A=
                 return -1;=0A=
         }=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
+        CLEAR_REQ(&req);=0A=
 =0A=
-        req->type =3D RAW1394_REQ_LOCK64;=0A=
-        req->generation =3D handle->generation;=0A=
-        req->tag =3D tag;=0A=
-=0A=
-        req->address =3D ((__u64)node << 48) | addr;=0A=
-        req->sendb =3D ptr2int(sendbuf);=0A=
-        req->recvb =3D ptr2int(result);=0A=
-        req->misc =3D extcode;=0A=
+        req.type =3D RAW1394_REQ_LOCK64;=0A=
+        req.generation =3D handle->generation;=0A=
+        req.tag =3D tag;=0A=
+=0A=
+        req.address =3D ((__u64)node << 48) | addr;=0A=
+        req.sendb =3D ptr2int(sendbuf);=0A=
+        req.recvb =3D ptr2int(result);=0A=
+        req.misc =3D extcode;=0A=
 =0A=
         switch (extcode) {=0A=
         case 3: /* EXTCODE_FETCH_ADD */=0A=
         case 4: /* EXTCODE_LITTLE_ADD */=0A=
                 sendbuf[0] =3D data;=0A=
-                req->length =3D 8;=0A=
+                req.length =3D 8;=0A=
                 break;=0A=
         default:=0A=
                 sendbuf[0] =3D arg;=0A=
                 sendbuf[1] =3D data;=0A=
-                req->length =3D 16;=0A=
+                req.length =3D 16;=0A=
                 break;=0A=
         }=0A=
 =0A=
-        return (int)write(handle->fd, req, sizeof(*req));=0A=
+        return (int)write(handle->fd, &req, sizeof(req));=0A=
 }=0A=
 =0A=
 =0A=
@@ -233,39 +233,39 @@=0A=
                             unsigned int speed, size_t length, =
quadlet_t *data,=0A=
                             unsigned long rawtag)=0A=
 {=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
+        CLEAR_REQ(&req);=0A=
 =0A=
-        req->type =3D RAW1394_REQ_ISO_SEND;=0A=
-        req->generation =3D handle->generation;=0A=
-        req->tag =3D rawtag;=0A=
+        req.type =3D RAW1394_REQ_ISO_SEND;=0A=
+        req.generation =3D handle->generation;=0A=
+        req.tag =3D rawtag;=0A=
 =0A=
-        req->address =3D ((__u64)channel << 48) | speed;=0A=
-        req->misc =3D (tag << 16) | sy;=0A=
-        req->length =3D length;=0A=
-        req->sendb =3D ptr2int(data);=0A=
+        req.address =3D ((__u64)channel << 48) | speed;=0A=
+        req.misc =3D (tag << 16) | sy;=0A=
+        req.length =3D length;=0A=
+        req.sendb =3D ptr2int(data);=0A=
 =0A=
-        return (int)write(handle->fd, req, sizeof(*req));=0A=
+        return (int)write(handle->fd, &req, sizeof(req));=0A=
 }=0A=
 =0A=
 int raw1394_start_async_send(struct raw1394_handle *handle,=0A=
                              size_t length, size_t header_length, =
unsigned int expect_response,=0A=
                              quadlet_t *data, unsigned long rawtag)=0A=
 {=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
+        CLEAR_REQ(&req);=0A=
 =0A=
-        req->type =3D RAW1394_REQ_ASYNC_SEND;=0A=
-        req->generation =3D handle->generation;=0A=
-        req->tag =3D rawtag;=0A=
+        req.type =3D RAW1394_REQ_ASYNC_SEND;=0A=
+        req.generation =3D handle->generation;=0A=
+        req.tag =3D rawtag;=0A=
 =0A=
-        req->length =3D length;=0A=
-        req->misc =3D (expect_response << 16) | (header_length & =
0xffff);=0A=
-        req->sendb =3D ptr2int(data);=0A=
+        req.length =3D length;=0A=
+        req.misc =3D (expect_response << 16) | (header_length & =
0xffff);=0A=
+        req.sendb =3D ptr2int(data);=0A=
 =0A=
-        return (int)write(handle->fd, req, sizeof(*req));=0A=
+        return (int)write(handle->fd, &req, sizeof(req));=0A=
 }=0A=
 =0A=
 =0A=
@@ -360,17 +360,17 @@=0A=
 int raw1394_start_phy_packet_write(struct raw1394_handle *handle, =0A=
 	quadlet_t data, unsigned long tag)=0A=
 {=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
+        CLEAR_REQ(&req);=0A=
 =0A=
-        req->type =3D RAW1394_REQ_PHYPACKET;=0A=
-        req->generation =3D handle->generation;=0A=
-        req->tag =3D tag;=0A=
+        req.type =3D RAW1394_REQ_PHYPACKET;=0A=
+        req.generation =3D handle->generation;=0A=
+        req.tag =3D tag;=0A=
 =0A=
-        req->sendb =3D data;=0A=
+        req.sendb =3D data;=0A=
 =0A=
-        return (int)write(handle->fd, req, sizeof(*req));=0A=
+        return (int)write(handle->fd, &req, sizeof(req));=0A=
 }=0A=
 =0A=
 int raw1394_phy_packet_write (struct raw1394_handle *handle, quadlet_t =
data)=0A=
@@ -384,16 +384,16 @@=0A=
 =0A=
 int raw1394_echo_request(struct raw1394_handle *handle, quadlet_t =
data)=0A=
 {=0A=
-        struct raw1394_request *req =3D &handle->req;=0A=
+        struct raw1394_request req;=0A=
         int retval=3D0;=0A=
 =0A=
-        CLEAR_REQ(req);=0A=
+        CLEAR_REQ(&req);=0A=
 =0A=
-        req->type =3D RAW1394_REQ_ECHO;=0A=
-        req->misc =3D data;=0A=
+        req.type =3D RAW1394_REQ_ECHO;=0A=
+        req.misc =3D data;=0A=
 =0A=
-        retval =3D (int)write(handle->fd, req, sizeof(*req));=0A=
-        if (retval =3D=3D sizeof(*req)) {=0A=
+        retval =3D (int)write(handle->fd, &req, sizeof(req));=0A=
+        if (retval =3D=3D sizeof(req)) {=0A=
                 return 0; /* succcess */=0A=
 	}=0A=
 	return -1;=0A=

------_=_NextPart_000_01C34F5E.FF7DA3D0--



