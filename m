Message-ID: <444BCF08.2090800@monom.org>
From: Daniel Wagner <wagi@monom.org>
MIME-Version: 1.0
Subject: Re: [Freebob-devel] sample rate
References: <443C3C3F.9060402@monom.org>
In-Reply-To: <443C3C3F.9060402@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr 23 12:02:01 2006
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: "freebob-devel@lists.sourceforge.net" <freebob-devel@lists.sourceforge.net>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

> FYI, I'm tracking down the problem with the non-functional sample rate 
> code. The problem is connected to interim responses from the device. 

This problem seems to be fixed with the libavc1394 INTERIM patches from 
Pieter.

Unfortunately, I have found another problem:

When I have simple extended stream format command send to the device the 
thing looks like this:

output on the pc:

wagi@newton:~/src/libfreebob/tests$ ./test-extplugcmd 0
request:
     0:  0x01    AVCCommand ctype
     1:  0xff    AVCCommand subunit (subunit_type = 31, subunit_id = 7)
     2:  0x2f    AVCCommand opcode
     3:  0xc1    ExtendedStreamFormatCmd subFunction
     4:  0x00    PlugAddress plugDirection
     5:  0x00    PlugAddress addressMode
     6:  0x00    UnitPlugAddress plugType
     7:  0x00    UnitPlugAddress plugId
     8:  0xff    UnitPlugAddress reserved
     9:  0xff    ExtendedStreamFormatCmd status
    10:  0x00    indexInStreamFormat
avc1394_send_command_block:  0xC12FFF01 0x00000000 0x0000FFFF (STATUS)
avc1394_transaction_block received response (retry 10):  0x0CFF2FC1 
0x00000000 0xFFFF0090 (IMPLEMENTED / STABLE)
response:
     0:  0x0c    AVCCommand ctype
     1:  0xff    AVCCommand subunit (subunit_type = 31, subunit_id = 7)
     2:  0x2f    AVCCommand opcode
     3:  0xc1    ExtendedStreamFormatCmd subFunction
     4:  0x00    PlugAddress plugDirection
     5:  0x00    PlugAddress addressMode
     6:  0x00    UnitPlugAddress plugType
     7:  0x00    UnitPlugAddress plugId
     8:  0xff    UnitPlugAddress reserved
     9:  0xff    ExtendedStreamFormatCmd status
    10:  0x00    indexInStreamFormat
    11:  0x90    FormatInformation hierarchy root
    12:  0x40    FormatInformation hierarchy level 1
    13:  0x03    FormatInformationStreamsCompound samplingFrequency
    14:  0x01    FormatInformationStreamsCompound rateControl
    15:  0x05    FormatInformationStreamsCompound numberOfStreamFormatInfos
    16:  0x02    StreamFormatInfo numberOfChannels
    17:  0x06    StreamFormatInfo streamFormat
    18:  0x02    StreamFormatInfo numberOfChannels
    19:  0x06    StreamFormatInfo streamFormat
    20:  0x02    StreamFormatInfo numberOfChannels
    21:  0x06    StreamFormatInfo streamFormat
    22:  0x02    StreamFormatInfo numberOfChannels
    23:  0x06    StreamFormatInfo streamFormat
    24:  0x01    StreamFormatInfo numberOfChannels
    25:  0x0d    StreamFormatInfo streamFormat

output on the device:

CType=Status(0x1), suType=Unit(0x1f), suId=0x7, opcode=Stream Format 
Support(0x2f),#operands=9
operands={c1,00,00,00,00,ff,ff,00,00,}
The following response was SUCCESSFULLY sent:
CType=Implemented/Stable(0xc), suType=Unit(0x1f), suId=0x7, 
opcode=Stream Format Support(0x2f),#operands=23
operands={c1,00,00,00,00,ff,ff,00,90,40,03,01,05,02,06,02,06,02,06,02,06,01,0d,}

As one can clearly see the device response with STABLE/IMPLEMENTED and 
the application parses it correctly.

So far so good. Now the same thing done but the extended stream format 
command is embedded in the libfreebob discovering code. So there were 
lots of commands in front:

on the pc:

request:
     0:  0x01    AVCCommand ctype
     1:  0xff    AVCCommand subunit (subunit_type = 31, subunit_id = 7)
     2:  0x2f    AVCCommand opcode
     3:  0xc1    ExtendedStreamFormatCmd subFunction
     4:  0x00    PlugAddress plugDirection
     5:  0x00    PlugAddress addressMode
     6:  0x00    UnitPlugAddress plugType
     7:  0x00    UnitPlugAddress plugId
     8:  0xff    UnitPlugAddress reserved
     9:  0xff    ExtendedStreamFormatCmd status
    10:  0x00    indexInStreamFormat
avc1394_send_command_block:  0xC12FFF01 0x00000000 0x0000FFFF (STATUS)
avc1394_transaction_block received response (retry 10):  0x08601A0F 
0x60066004 0x00000000 (NOT IMPLEMENTED)
response:
     0:  0x08    AVCCommand ctype
     1:  0x60    AVCCommand subunit (subunit_type = 12, subunit_id = 0)
     2:  0x1a    AVCCommand opcode
     3:  0x0f    ExtendedStreamFormatCmd subFunction
     4:  0x60    PlugAddress plugDirection
     5:  0x06    PlugAddress addressMode
     6:  0x60    UnitPlugAddress plugType
     7:  0x04    UnitPlugAddress plugId
     8:  0xff    UnitPlugAddress reserved
     9:  0xff    ExtendedStreamFormatCmd status
cmdSuccess = 1, response = 8

on the device:
CType=Status(0x1), suType=Unit(0x1f), suId=0x7, opcode=Stream Format 
Support(0x2f),#operands=9
operands={c1,00,00,00,00,ff,ff,00,00,}
The following response was SUCCESSFULLY sent:
CType=Implemented/Stable(0xc), suType=Unit(0x1f), suId=0x7, 
opcode=Stream Format Support(0x2f),#operands=23
operands={c1,00,00,00,00,ff,ff,00,90,40,03,01,05,02,06,02,06,02,06,02,06,01,0d,}

The last log entry from avc1394_transaction_block tells me that there is 
still something in the lower levels broken. BTW, this problem seems only 
the be present if the libfreebob code is running in release mode (no 
output). And it is not completely reliable reproducible.

daniel





