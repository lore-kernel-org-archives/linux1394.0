Subject: Re: [libdc1394-devel] Re: get_shutter causing lock ups
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1056929350.17319.10.camel@dan>
References: <200306271003.24156.Daniel.A.Christian@NASA.gov>
	 <1056929350.17319.10.camel@dan>
Message-Id: <1056932506.7623.6.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 29 17:23:18 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel.A.Christian@NASA.gov
Cc: linux1394-devel@lists.sourceforge.net, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

On Sun, 2003-06-29 at 19:29, Dan Dennedy wrote:
> On Fri, 2003-06-27 at 13:03, Dan Christian wrote:
> > Could I be shutting down the video transmission wrong?  For each camera, 
> 
> That is when I am seeing an oops--on stopping capture.

I just found a way to eliminate the problem for me. Normally, a loop
runs calling dc1394_dma_single/multi_capture(), followed by processing
frames, followed by dc1394_dma_done_with_buffer() for each camera.
I noticed that upon exiting the loop to stop capture, I was getting
video1394 WAIT and QUEUE IOCTL errors except on an oops only a WAIT
error occurred. So, I added a check to not call done_with_buffer which
is waht calls the QUEUE IOCTL:
if (dc1394_dma_single_capture() == DC1394_SUCCESS) {
	process_frame();
	dc1394_dma_done_with_buffer();
}
My oops are gone.






