Message-ID: <40A9D977.4040504@uni-osnabrueck.de>
From: Sascha Lange <salange@uni-osnabrueck.de>
MIME-Version: 1.0
Subject: video1394 / libdc1394: dma capture one frame behind
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 18 02:39:01 2004
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I've experienced a problem using libdc1394 to capture images: It seems as i=
f the image that is resturned by the function is always at least one frame =
behind. As if this might be a problem of video1394, I send you a copy of th=
e original report to the developers of the libdc1394:

On Tue, 2004-05-18 at 09:27, Sascha Lange wrote:

>> I'm part of the "Tribots" Robot Soccer Team (
>> http://www.tribots.de.vu/ , University of Osnabr=FCck, Germany) that
>> develops a mobile soccer robot (since 2 years) and has participated in
>> several RoboCup events. Right from the start, we're employing a Sony
>> DFW-V500 (and an hyperbolic mirror to get an omnidirectional view of
>> the surrounding area) together with the linux ieee1394 stack and the
>> libdc1394 very successfully (won German Open 2004 :-).
>>=20
>> But now, as we're speeding up our robot (in preparation for the
>> RoboCup World Championship 2004) for several factors to move up to 7.5
>> m/s, we're facing a real problem: When using libdc1394's dma capture
>> facilities (blocking mode), we're observing the library to be always
>> one image "late". Independently from the setting of the framerate
>> (respectivly the frequency of dma_capture calls) one always gets the
>> frame that should have been returned on the last call. If one inserted
>> a delay of several seconds between two subsequent capture-calls, one
>> would get an image, that is several seconds old.
>>=20
>> I've inspected the implementation of the ring-buffer but have not
>> found the reason there. It seems, as the image that the capture-call
>> has waited for is simply not in the ring-buffer when the function
>> returns to the calling routine.
>>=20
>> As this problem causes the visual information to be already more than
>> 30 ms old before the image processing could start, it's impossible to
>> react quickly enough to sudden changes in the environment when moving
>> with the desired velocity.
>

I would be really glad, if someone could help...

Best regards,
Sascha.

--=20
MSc Sascha Lange

Universit=E4t Osnabr=FCck
Neuroinformatik Gruppe
FB Informatik / Mathematik
Kognitionswissenschaft

Albrechtstr. 28, Geb. 31, Zi. 371
49069 Osnabr=FCck

EMail: salange@uos.de
Telefon: 0541 / 969 2245
Fax: 0541 / 969 2246





