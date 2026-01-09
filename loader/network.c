#include <windows.h>
#include <stdio.h>
#include <wininet.h>
#include "config/common.h"

#pragma comment (lib, "Wininet.lib")

// TODO: Implement payload download functionality
BOOL GetPayload(LPCWSTR szUrl, PBYTE* pPayloadBytes, SIZE_T* sPayloadSize) {

    HINTERNET hInternet = NULL, hInternetFile = NULL;
    DWORD dwBytesRead = 0;
    SIZE_T sSize = 0;
    PBYTE pBytes = NULL, pTmpBytes = NULL;

    // TODO: Implement WinInet download logic

    return FALSE;
}
