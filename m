Subject: Re: kernel BUG at drivers/ieee1394/dma.c:173!
From: "Valery A. Bickov" <valery.bickov@gmail.com>
In-Reply-To: <497F32D5.1030304@s5r6.in-berlin.de>
References: <1233053211.5434.9.camel@monster.ev>
	<497F32D5.1030304@s5r6.in-berlin.de>
Content-Type: multipart/mixed; boundary="=-oWVVP89w9YrrbAqTv111"
Date: Thu, 29 Jan 2009 14:17:07 +0300
Message-Id: <1233227827.4923.32.camel@monster.ev>
Mime-Version: 1.0
Reply-To: valery.bickov@gmail.com
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-oWVVP89w9YrrbAqTv111
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hello!

For a while I've writ two samples which produces kernel bug. Samples are
identically with the exception of that first has more console output and
checks that camera supports desired format_7 mode.

Normally program must write information about connected camera and
supported format_7 modes, and smth like

Setting ROI mode 0...
Setting ROI region (0, 20, 400, 420)...
Starting camera...
Camera started
<after 5 seconds>
Stopping camera...
Camera stopped

But with bad region of interest I've got the next:

Setting ROI mode 0...
Setting ROI region (440, 360, 480, 380)...
Starting camera...

And at this point computer freezes, I can only reboot it using magic
SysRq.

I'm using libdc1394 version 2.0.3.

Waiting for an answer...


В Втр, 27/01/2009 в 17:14 +0100, Stefan Richter пишет:
> Valery A. Bickov wrote:
> > kernel BUG at drivers/ieee1394/dma.c:173!
> ...
> > RIP: 0010:[<ffffffffa000ea7e>]  [<ffffffffa000ea7e>] dma_region_offset_to_bus+0x4e/0x60 [ieee1394]
> ...
> > Call Trace:
> >  [<ffffffffa098d2d2>] ? video1394_ioctl+0x542/0x1970 [video1394]
> 
> That's
> 	BUG_ON(i >= dma->n_dma_pages);
> in dma_region_find(), and i is supposed to be the index of a page in the
> DMA buffer.  i >= dma->n_dma_pages means that the caller looked for an
> address which is outside of the buffer.
> 
> A video1394 capture client could get into this either via
> initialize_dma_ir_prg() = VIDEO1394_IOC_LISTEN_CHANNEL or
> reprogram_dma_ir_prg() = VIDEO1394_IOC_LISTEN_QUEUE_BUFFER.
> 
> Could you find out which one of these triggers the bug, or better yet,
> what sequence of ioctls or perhaps what sequence of libdc1394 calls lead
> to it?
> 
> A side note:
> 
> The BUG_ON in dma_region_find() is a very bad choice (apparently made by
> the original authors of the ieee1394/dma facility right from the start).
>  dma_region_find() should instead return an error and all its callers
> (and their callers...) should handle it as best as they can.
> 
> So the proper fix would be to rewrite this part of the stack to enable
> error handling.  But a more realistic fix is to get drivers/firewire
> ready for public consumption and turn the lights off at drivers/ieee1394...

--=-oWVVP89w9YrrbAqTv111
Content-Disposition: attachment; filename=libdc1394_roi_fail.cpp
Content-Type: text/x-c++src; name=libdc1394_roi_fail.cpp; charset=utf-8
Content-Transfer-Encoding: 7bit

#include <dc1394/dc1394.h>
#include <iostream>
#include <string>

using namespace std;

string lastErrorMsg(dc1394error_t sError)
{
	return sError > 0 ? dc1394_error_get_string(sError) : "";
}

int main()
{
try{
	dc1394_t* d = dc1394_new();
	if (!d)
		throw "Cannot initialize dc1394";

	// Getting list of cameras
	dc1394error_t sError;
	dc1394camera_list_t*	sCamerasList;
	if ((sError = dc1394_camera_enumerate(d, &sCamerasList)) != DC1394_SUCCESS)
		throw "Cannot get list of cameras: " + lastErrorMsg(sError);

	if (!sCamerasList->num)
		throw "No cameras were found: connect one";

	// Using camera number 0
	dc1394camera_t* const sCamera = dc1394_camera_new(d, sCamerasList->ids[0].guid);
	if (!sCamera)
		throw "Failed to initialize camera with node 0";
	dc1394_camera_print_info(sCamera, stdout);

	dc1394_camera_free_list(sCamerasList);
	dc1394_free(d);

	// Set ISO speed
	if ((sError = dc1394_video_set_iso_speed(sCamera, DC1394_ISO_SPEED_400)) != DC1394_SUCCESS)
		throw "Unable to set iso speed for camera with node 0: " + lastErrorMsg(sError);

	// Check ROI support
	dc1394format7modeset_t sFormat7ModeSet;
	if ((sError = dc1394_format7_get_modeset(sCamera, &sFormat7ModeSet)) != DC1394_SUCCESS)
		throw "Could not get information about ROI modes for camera with node 0: " + lastErrorMsg(sError);

	cout << "ROI Modes:" << endl;
	dc1394format7mode_t* sFormat7Mode = sFormat7ModeSet.mode;
	for (size_t i = 0; i < DC1394_VIDEO_MODE_FORMAT7_NUM; ++i, ++sFormat7Mode)
	{
		cout << "\tMode " << i;
		if (!sFormat7Mode->present)
		{
			cout << " is not supported" << endl;
			continue;
		}
		// We are interesting only DC1394_COLOR_CODING_MONO8
		const dc1394color_coding_t* sColorCoding = sFormat7Mode->color_codings.codings;
		const uint32_t sColorCodingsNum = sFormat7Mode->color_codings.num;
		if (find(sColorCoding, sColorCoding + sColorCodingsNum, DC1394_COLOR_CODING_MONO8)
				  == sColorCoding + sColorCodingsNum)
		{
			cout << " is not support DC1394_COLOR_CODING_MONO8" << endl;
			continue;
		}
		cout << endl;
		cout << "\t\tmax size x: " << sFormat7Mode->max_size_x;
		cout << "\t\tmax size y: " << sFormat7Mode->max_size_y;
		cout << "\t\tunit size x: " << sFormat7Mode->unit_size_x;
		cout << "\t\tunit size y: " << sFormat7Mode->unit_size_y;
		cout << "\t\tunit pos x: " << sFormat7Mode->unit_pos_x;
		cout << "\t\tunit pos y: " << sFormat7Mode->unit_pos_y;
		cout << endl;
	}

	const size_t sROIMode = 0;
	cout << "Setting ROI mode " << sROIMode << "..." << endl;
	const dc1394video_mode_t sVideoMode =
			static_cast<dc1394video_mode_t>(DC1394_VIDEO_MODE_FORMAT7_0 + sROIMode);

	// Normal values:	0, 20, 400, 420
	// Bad values:		440, 360, 480, 380
	const int sLeft = 440;
	const int sTop = 360;
	const int sRight = 480;		// not including
	const int sBottom = 380;	// not including
	cout << "Setting ROI region (" << sLeft << ", " << sTop << ", " << sRight << ", " << sBottom << ")..." << endl;
	if ((sError = dc1394_format7_set_roi(
						sCamera,
						sVideoMode,
						DC1394_COLOR_CODING_MONO8,
						DC1394_USE_MAX_AVAIL,
						sLeft,
						sTop,
						sRight - sLeft,
						sBottom - sTop)
		) != DC1394_SUCCESS)
		throw "Can't set ROI:" + lastErrorMsg(sError);
	if ((sError = dc1394_video_set_mode(sCamera, sVideoMode)) != DC1394_SUCCESS)
			throw "Can't set ROI mode: " + lastErrorMsg(sError);
	float sFrameInterval;
	dc1394_format7_get_frame_interval(sCamera, sVideoMode, &sFrameInterval);
	cout << "Frame interval is " << sFrameInterval << endl;

	const int DMA_BUFFERS_COUNT	= 2;
	const int DROP_FRAMES		= 1;

	cout << "Starting camera..." << endl;
	if ((sError = dc1394_capture_setup(sCamera, DMA_BUFFERS_COUNT, DROP_FRAMES)) != DC1394_SUCCESS)
		throw "Unable to start camera capture: " + lastErrorMsg(sError);
	if ((sError = dc1394_video_set_transmission(sCamera, DC1394_ON)) != DC1394_SUCCESS)
		throw "Unable to start camera iso transmission: " + lastErrorMsg(sError);
	cout << "Camera started" << endl;

	sleep (5);

	cout << "Stopping camera..." << endl;
	if ((sError = dc1394_video_set_transmission(sCamera, DC1394_OFF)) != DC1394_SUCCESS)
		throw "Unable to stop camera iso transmission:" + lastErrorMsg(sError);
	if ((sError = dc1394_capture_stop(sCamera)) != DC1394_SUCCESS)
		throw "Unable to stop camera capture: " + lastErrorMsg(sError);
	cout << "Camera stopped" << endl;

	dc1394_camera_set_power(sCamera, DC1394_OFF);
	dc1394_camera_free(sCamera);


	return EXIT_SUCCESS;
}
catch (const string& ex)
{
	cerr << "Exception thrown: " << ex << endl;
	return EXIT_FAILURE;
}
catch (const char* ex)
{
	cerr << "Exception thrown: " << ex << endl;
	return EXIT_FAILURE;
}
catch (...)
{
	cerr << "Unknown exception thrown" << endl;
	return EXIT_FAILURE;
}
}


--=-oWVVP89w9YrrbAqTv111
Content-Disposition: attachment; filename=libdc1394_roi_fail_quiet.cpp
Content-Type: text/x-c++src; name=libdc1394_roi_fail_quiet.cpp; charset=utf-8
Content-Transfer-Encoding: 7bit

#include <dc1394/dc1394.h>
#include <iostream>
#include <string>

using namespace std;

int main()
{
	dc1394_t* d = dc1394_new();
	dc1394error_t sError;
	dc1394camera_list_t*	sCamerasList;
	dc1394_camera_enumerate(d, &sCamerasList);
//	if (!sCamerasList->num)
//		throw "No cameras were found: connect one";

	dc1394camera_t* const sCamera = dc1394_camera_new(d, sCamerasList->ids[0].guid);
	dc1394_camera_print_info(sCamera, stdout);
	dc1394_camera_free_list(sCamerasList);
	dc1394_free(d);
	dc1394_video_set_iso_speed(sCamera, DC1394_ISO_SPEED_400);
	const size_t sROIMode = 0;
	const dc1394video_mode_t sVideoMode =
			static_cast<dc1394video_mode_t>(DC1394_VIDEO_MODE_FORMAT7_0 + sROIMode);

	// Normal values:	0, 20, 400, 420
	// Bad values:		440, 360, 480, 380
	const int sLeft = 440;
	const int sTop = 360;
	const int sRight = 480;		// not including
	const int sBottom = 380;	// not including
	dc1394_format7_set_roi(
				sCamera,
				sVideoMode,
				DC1394_COLOR_CODING_MONO8,
				DC1394_USE_MAX_AVAIL,
				sLeft,
				sTop,
				sRight - sLeft,
				sBottom - sTop);
	dc1394_video_set_mode(sCamera, sVideoMode);

	const int DMA_BUFFERS_COUNT	= 2;
	const int DROP_FRAMES		= 1;
	dc1394_capture_setup(sCamera, DMA_BUFFERS_COUNT, DROP_FRAMES);
	dc1394_video_set_transmission(sCamera, DC1394_ON);
	sleep (5);
	dc1394_video_set_transmission(sCamera, DC1394_OFF);
	dc1394_capture_stop(sCamera);
	dc1394_camera_set_power(sCamera, DC1394_OFF);
	dc1394_camera_free(sCamera);

	return EXIT_SUCCESS;
}


--=-oWVVP89w9YrrbAqTv111--




