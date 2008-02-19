Message-ID: <47BB0F99.3080101@control.lth.se>
Date: Tue, 19 Feb 2008 18:19:21 +0100
From: Anders Blomdell <anders.blomdell@control.lth.se>
MIME-Version: 1.0
Subject: Image interleave with juju stack and 2 cameras
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Resend of (almost identical) message sent to linux1394-user, please bear with me.

Anders Blomdell wrote:
> When using the juju stack, linux-2.6.25-rc2 libdc1394-2.0.1, libraw1394-1.3.0
> and 2 identical basler cameras, a program that essentially runs the loop below
> (error handling and initializations omitted for clarity), data from the two
> cameras gets mixed in the returned images, when running the old firewire stack
> (same versions of libdc and libraw, but not configured --with-juju-dir), images
> from the two cameras are separated. Does anybody have an idea of where to start
> to fix this problem?
> 
>   int i;
>   dc1394camera_t *cameras[MAX_NUM_CAMS];
>   IplImage* cvimage;
>   dc1394video_frame_t *frame;
>   dc1394camera_list_t *camera_list;
>   unsigned int roi_width = 400;
>   unsigned int roi_height = 200;
>   char *rgb;
>   ...
>   while (!quit_view) {
>     for (i = 0 ; i < camera_list->num ; i++) {
>       dc1394_capture_dequeue(cameras[i], DC1394_CAPTURE_POLICY_POLL, &frame);
>       dc1394_bayer_decoding_8bit(frame->image, rgb,
>                                      roi_width, roi_height,
>                                      DC1394_COLOR_FILTER_GRBG,
>                                      DC1394_BAYER_METHOD_SIMPLE);
>       dc1394_capture_enqueue(cameras[i], frame);
>       cvSetImageData (cvimage, rgb, roi_width*3);
>       cvShowImage( window_names[i], cvimage );
>       cvWaitKey(10);
>     }
>   }
> 
> 
> 
> This is some of the info returned by basler_sff_info:
> 
> Vendor                            :     Basler
> Model                             :     A602fc
> Unit                              :     0
> Specifications ID                 :     0xa02d
> Software revision                 :     0x102
> IIDC version code                 :     547
> Unit directory offset             :     0x434
> Unit dependent directory offset   :     0x444
> Commands registers base           :     0xf00000
> Unique ID                         :     0x0030530001374980
> Vendor ID                         :     0x3053
> Model ID                          :     0x0
> Advanced features found at offset :     0x2f00000
> 1394b mode capable (>=800Mbit/s)  :     No

Stefan Richter wrote:
> Perhaps better ask at libdc1394-devel@lists.sourceforge.net  (You
> should subscribe if you want to post there.)
> 
> Note, it is essential that
>   - the cameras have different Unique IDs,
Yes, they have different UID's

>   - libdc1394 instructs the cameras to stream to different iso channels.
I was under the impression that libdc1394-2.0 did the ISO allocation automatically.

/Anders

-- 
Anders Blomdell                  Email: anders.blomdell@control.lth.se
Department of Automatic Control
Lund University                  Phone:    +46 46 222 4625
P.O. Box 118                     Fax:      +46 46 138118
SE-221 00 Lund, Sweden




