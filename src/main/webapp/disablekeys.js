// Disable right-click context menu

document.addEventListener('contextmenu', function(e) {

    e.preventDefault();

    alert('Right-click is disabled on this page.');

});



// Disable certain key combinations

document.addEventListener('keydown', function(e) {

    if (e.ctrlKey && (e.key === 'c' || e.key === 'v' || e.key === 'x' || e.key === 'p' || e.key === 'a')) {

        e.preventDefault();

        alert('This action is disabled on this page.');

    }

    if (e.key === 'PrintScreen') {

        e.preventDefault();

        alert('PrintScreen is disabled on this page.');

    }

});



// Block screen recording

navigator.mediaDevices.getDisplayMedia = function() {

    alert('Screen recording is disabled.');

    return Promise.reject(new Error('Screen recording is disabled.'));

};



// Block audio/video recording

navigator.mediaDevices.getUserMedia = function(constraints) {

    if (constraints.video || constraints.audio) {

        alert('Audio/Video recording is disabled.');

        return Promise.reject(new Error('Audio/Video recording is disabled.'));

    }

    return Promise.resolve(null);

};

/**
 * 
 */